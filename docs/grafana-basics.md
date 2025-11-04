# Grafana Basics

## What is Grafana?

Grafana is an open-source analytics and interactive visualization web application. It provides charts, graphs, and alerts for the web when connected to supported data sources.

## Key Concepts

### 1. Data Sources
Grafana supports many data sources including:
- Prometheus
- InfluxDB
- Elasticsearch
- MySQL, PostgreSQL
- CloudWatch, Azure Monitor
- And many more

### 2. Dashboards
Dashboards are collections of panels that display data from one or more data sources.

### 3. Panels
Panels are the basic building blocks of dashboards. Each panel can display data in different ways:
- Time series
- Stat panels
- Bar charts
- Pie charts
- Tables
- Heatmaps
- And more

### 4. Queries
Each panel queries data from a data source using the appropriate query language (PromQL for Prometheus).

## Creating Your First Dashboard

### Step 1: Add a Data Source
1. Go to Configuration → Data Sources
2. Click "Add data source"
3. Select Prometheus
4. Enter the URL: `http://prometheus:9090`
5. Click "Save & Test"

### Step 2: Create a Dashboard
1. Go to Dashboards → New Dashboard
2. Click "Add Panel"
3. Choose a visualization type
4. Write your query
5. Configure the panel settings

### Step 3: Configure Panels

#### Time Series Panel
```promql
# Basic query
rate(http_requests_total[5m])

# With labels
rate(http_requests_total{method="GET"}[5m])

# Multiple series
rate(http_requests_total{method="GET"}[5m])
rate(http_requests_total{method="POST"}[5m])
```

#### Stat Panel
```promql
# Current value
active_connections

# Average over time
avg_over_time(active_connections[5m])
```

## Panel Types

### 1. Time Series
Best for showing data over time with multiple series.

**Query:**
```promql
rate(http_requests_total[5m])
```

**Configuration:**
- Unit: reqps (requests per second)
- Legend: Show legend
- Tooltip: All series

### 2. Stat
Shows a single number with optional sparkline.

**Query:**
```promql
active_connections
```

**Configuration:**
- Unit: short
- Color mode: Value
- Graph mode: Area

### 3. Bar Chart
Good for comparing values across categories.

**Query:**
```promql
sum by (method) (rate(http_requests_total[5m]))
```

### 4. Pie Chart
Shows proportions of a whole.

**Query:**
```promql
sum by (status) (rate(http_requests_total[5m]))
```

### 5. Table
Shows data in tabular format.

**Query:**
```promql
topk(10, rate(http_requests_total[5m]))
```

## Dashboard Features

### Variables
Create dynamic dashboards with variables:

1. Go to Dashboard Settings → Variables
2. Add a new variable
3. Configure the variable (Query, Custom, etc.)
4. Use the variable in queries: `$variable_name`

**Example:**
- Variable: `instance`
- Query: `label_values(http_requests_total, instance)`
- Use in query: `rate(http_requests_total{instance="$instance"}[5m])`

### Annotations
Add context to your dashboards:

1. Go to Dashboard Settings → Annotations
2. Add annotation
3. Configure query and display options

### Alerting
Set up alerts on panels:

1. Edit panel → Alert tab
2. Configure alert conditions
3. Set notification channels
4. Configure alert rules

## Best Practices

### Dashboard Design
1. **Keep it simple**: Don't overcrowd dashboards
2. **Use consistent colors**: Establish a color scheme
3. **Group related metrics**: Use rows to organize panels
4. **Add context**: Use text panels for explanations

### Query Optimization
1. **Use appropriate time ranges**: Don't query too much data
2. **Use recording rules**: Pre-compute expensive queries
3. **Limit series**: Use `topk()` or `bottomk()` to limit results

### Performance
1. **Use data source caching**: Enable query caching
2. **Optimize queries**: Use appropriate time ranges
3. **Use template variables**: Reduce query complexity

## Common Dashboard Patterns

### 1. Application Overview
- Request rate
- Error rate
- Response time
- Active users

### 2. Infrastructure
- CPU usage
- Memory usage
- Disk usage
- Network traffic

### 3. Business Metrics
- Revenue
- User registrations
- Feature usage
- Conversion rates

## Advanced Features

### 1. Transformations
- Rename fields
- Calculate new fields
- Filter data
- Group by

### 2. Overrides
- Override field properties
- Change colors
- Modify units
- Hide series

### 3. Links
- Add links to other dashboards
- Link to external URLs
- Dynamic links with variables

### 4. Sharing
- Export dashboards
- Share via URL
- Embed in other applications
