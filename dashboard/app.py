
import streamlit as st
import pandas as pd
import plotly.express as px
from sqlalchemy import create_engine, text
from urllib.parse import quote_plus

# =====================================
# PAGE CONFIGURATION
# =====================================

st.set_page_config(
    page_title="E-Commerce BI Dashboard",
    page_icon="🛒",
    layout="wide"
)

st.title("🛒 E-Commerce Business Intelligence")
st.caption("Sales | Customers | Products | Sellers | Payments | Logistics")

# =====================================
# DATABASE CONNECTION
# =====================================

@st.cache_resource
def get_engine():
    config = st.secrets["mysql"]
    password = quote_plus(config["password"])

    url = (
        f"mysql+pymysql://{config['username']}:{password}"
        f"@{config['host']}:{config['port']}/{config['database']}"
    )

    return create_engine(url, pool_pre_ping=True)


engine = get_engine()


@st.cache_data(ttl=300)
def query(sql):
    with engine.connect() as conn:
        return pd.read_sql(text(sql), conn)


# =====================================
# DATABASE STATUS
# =====================================

try:
    query("SELECT 1")
    st.success("MySQL Connected Successfully")
except Exception as e:
    st.error(f"Database connection failed: {e}")
    st.stop()


# =====================================
# SIDEBAR
# =====================================

st.sidebar.title("Dashboard Controls")

if st.sidebar.button("🔄 Refresh Dashboard"):
    st.cache_data.clear()
    st.rerun()

st.sidebar.info("Data Source: MySQL | Olist Dataset")


# =====================================
# 1. BUSINESS OVERVIEW
# =====================================

st.header("📊 Business Overview")

kpi_sql = """
SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT CASE
        WHEN o.order_status = 'delivered'
        THEN o.order_id END) AS delivered_orders,
    COUNT(DISTINCT o.customer_id) AS total_customers,
    ROUND(SUM(CASE
        WHEN o.order_status = 'delivered'
        THEN oi.price ELSE 0 END), 2) AS revenue
FROM orders o
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id;
"""

kpi = query(kpi_sql).iloc[0]

review = query("""
SELECT ROUND(AVG(review_score), 2) AS avg_review
FROM order_reviews
""").iloc[0]["avg_review"]

c1, c2, c3, c4, c5 = st.columns(5)

c1.metric("Total Revenue", f"R$ {kpi['revenue']/1_000_000:.2f}M")
c2.metric("Total Orders", f"{kpi['total_orders']:,}")
c3.metric("Delivered Orders", f"{kpi['delivered_orders']:,}")
c4.metric("Customers", f"{kpi['total_customers']:,}")
c5.metric("Average Review", f"{review:.2f}/5")


# =====================================
# 2. MONTHLY SALES
# =====================================

st.divider()
st.header("📈 Sales Performance")

monthly = query("""
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
    ROUND(SUM(oi.price), 2) AS revenue,
    COUNT(DISTINCT o.order_id) AS orders
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY month
ORDER BY month
""")

fig = px.line(
    monthly,
    x="month",
    y="revenue",
    markers=True,
    title="Monthly Revenue Trend"
)
st.plotly_chart(fig, use_container_width=True)

st.dataframe(monthly, use_container_width=True, hide_index=True)


# =====================================
# 3. PRODUCT CATEGORY PERFORMANCE
# =====================================

st.divider()
st.header("🛍️ Product Category Analysis")

category = query("""
SELECT
    COALESCE(t.product_category_name_english,
             p.product_category_name,
             'Unknown') AS category,
    ROUND(SUM(oi.price), 2) AS revenue,
    COUNT(DISTINCT oi.order_id) AS orders,
    COUNT(oi.order_item_id) AS items
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY category
ORDER BY revenue DESC
LIMIT 15
""")

fig = px.bar(
    category,
    x="revenue",
    y="category",
    orientation="h",
    title="Top 15 Product Categories by Revenue"
)
fig.update_layout(yaxis={"categoryorder": "total ascending"})
st.plotly_chart(fig, use_container_width=True)


# =====================================
# 4. CUSTOMER RFM SEGMENTATION
# =====================================

st.divider()
st.header("👥 Customer Segmentation")

rfm = query("""
SELECT
    customer_segment,
    COUNT(*) AS customers
FROM vw_customer_rfm_segments
GROUP BY customer_segment
ORDER BY customers DESC
""")

col1, col2 = st.columns(2)

with col1:
    fig = px.pie(
        rfm,
        names="customer_segment",
        values="customers",
        hole=0.4,
        title="Customer Distribution by Segment"
    )
    st.plotly_chart(fig, use_container_width=True)

with col2:
    fig = px.bar(
        rfm,
        x="customer_segment",
        y="customers",
        title="Customer Count by Segment"
    )
    st.plotly_chart(fig, use_container_width=True)

st.dataframe(rfm, use_container_width=True, hide_index=True)

# =====================================
# 5. SELLER PERFORMANCE
# =====================================

st.divider()
st.header("🏪 Seller Performance")

seller = query("""
SELECT
    oi.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS revenue
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY oi.seller_id
ORDER BY revenue DESC
LIMIT 10
""")

fig = px.bar(
    seller,
    x="seller_id",
    y="revenue",
    title="Top 10 Sellers by Revenue"
)
st.plotly_chart(fig, use_container_width=True)


# =====================================
# 6. PAYMENT ANALYSIS
# =====================================

st.divider()
st.header("💳 Payment Analysis")

payment = query("""
SELECT
    payment_type,
    COUNT(*) AS transactions,
    ROUND(SUM(payment_value), 2) AS payment_value
FROM order_payments
GROUP BY payment_type
ORDER BY payment_value DESC
""")

col1, col2 = st.columns(2)

with col1:
    fig = px.pie(
        payment,
        names="payment_type",
        values="payment_value",
        hole=0.4,
        title="Payment Value by Method"
    )
    st.plotly_chart(fig, use_container_width=True)

with col2:
    fig = px.bar(
        payment,
        x="payment_type",
        y="payment_value",
        title="Payment Method Revenue"
    )
    st.plotly_chart(fig, use_container_width=True)


# =====================================
# 7. DELIVERY ANALYTICS
# =====================================

st.divider()
st.header("🚚 Delivery & Logistics")

delivery = query("""
SELECT
    ROUND(AVG(
        DATEDIFF(
            order_delivered_customer_date,
            order_purchase_timestamp
        )
    ), 2) AS avg_delivery_days,

    ROUND(AVG(
        DATEDIFF(
            order_estimated_delivery_date,
            order_delivered_customer_date
        )
    ), 2) AS avg_days_before_estimate

FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL
AND order_estimated_delivery_date IS NOT NULL
""").iloc[0]

d1, d2 = st.columns(2)

d1.metric(
    "Average Delivery Time",
    f"{delivery['avg_delivery_days']} days"
)

d2.metric(
    "Average Days Before/After Estimate",
    f"{delivery['avg_days_before_estimate']} days"
)

delivery_status = query("""
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC
""")

fig = px.bar(
    delivery_status,
    x="order_status",
    y="total_orders",
    title="Order Status Distribution"
)
st.plotly_chart(fig, use_container_width=True)


# =====================================
# 8. GEOGRAPHIC SALES
# =====================================

st.divider()
st.header("🌎 Geographic Sales Analysis")

geography = query("""
SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS revenue
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY revenue DESC
""")

fig = px.bar(
    geography,
    x="customer_state",
    y="revenue",
    title="Revenue by Brazilian State"
)
st.plotly_chart(fig, use_container_width=True)

st.dataframe(geography, use_container_width=True, hide_index=True)


# =====================================
# FOOTER
# =====================================

st.divider()

st.caption(
    "E-Commerce Business Intelligence Dashboard | "
    "MySQL + SQL + Python + Streamlit + Plotly"
)

st.caption("Data Source: Olist Brazilian E-Commerce Dataset")
