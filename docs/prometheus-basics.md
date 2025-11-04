# Prometheus Basics

## What is Prometheus?

Prometheus is an open-source systems monitoring and alerting toolkit. It collects metrics from configured targets at given intervals, evaluates rule expressions, displays the results, and can trigger alerts if some condition is observed to be true.

## Key Concepts

### 1. Metrics
Metrics are the fundamental data points that Prometheus collects. There are four main types:

- **Counter**: A cumulative metric that represents a single monotonically increasing counter
- **Gauge**: A metric that represents a single numerical value that can arbitrarily go up and down
- **Histogram**: A metric that samples observations and counts them in configurable buckets
- **Summary**: A metric that samples observations and provides quantiles over a sliding time window

### 2. Time Series
Prometheus stores all data as time series - streams of timestamped values belonging to the same metric and the same set of labeled dimensions.

### 3. Labels
Labels are key-value pairs that provide additional dimensions to metrics. They allow you to slice and dice your data.

## PromQL (Prometheus Query Language)

PromQL is a functional query language that lets you select and aggregate time series data in real time.

### Basic Queries

```promql
# Select all time series with the metric name
http_requests_total

# Select time series with specific labels
http_requests_total{method="GET"}

# Select time series with multiple label matchers
http_requests_total{method="GET", status="200"}

# Use regular expressions
http_requests_total{method=~"GET|POST"}

# Select time series with label values that don't match
http_requests_total{method!="GET"}
```

### Rate and Increase

```promql
# Calculate per-second rate of increase
rate(http_requests_total[5m])

# Calculate the increase over a time range
increase(http_requests_total[1h])
```

### Aggregation

```promql
# Sum across all instances
sum(http_requests_total)

# Sum by specific labels
sum by (method) (http_requests_total)

# Count the number of time series
count(http_requests_total)

# Average across instances
avg(http_requests_total)
```

### Mathematical Operations

```promql
# Calculate error rate
rate(http_requests_total{status=~"5.."}[5m]) / rate(http_requests_total[5m])

# Calculate 95th percentile
histogram_quantile(0.95, rate(http_request_duration_seconds_bucket[5m]))
```

## PromQL Functions Reference

PromQL provides a comprehensive set of functions organized into several categories:

### 1. Aggregation Functions
- `sum()`, `min()`, `max()`, `avg()`, `count()` - Basic aggregations
- `stddev()`, `stdvar()` - Statistical aggregations
- `quantile()` - Quantile calculation
- `count_values()` - Count unique values
- `group()` - Existence check

#### Standard Deviation (`stddev()`)
The `stddev()` function calculates the standard deviation of values across time series, measuring data variability:

```promql
# Basic standard deviation
stddev(cpu_usage_percent)

# Standard deviation with time range
stddev(cpu_usage_percent[5m])

# Grouped standard deviation
stddev by (instance) (http_request_duration_seconds)

# Monitor response time consistency
stddev(http_request_duration_seconds)

# Alert on high variability
stddev(http_request_duration_seconds) > 1.0
```

**Interpretation:**
- **Low stddev** = Consistent values (good for performance)
- **High stddev** = Variable values (may indicate issues)
- **Coefficient of variation**: `stddev(metric) / avg(metric)`

### 2. Rate Functions
- `rate()` - Per-second rate of increase
- `increase()` - Total increase over time range
- `irate()` - Instant rate (last two points)
- `delta()` - Difference between first and last value

### 3. Time Functions
- `time()` - Current Unix timestamp
- `timestamp()` - Timestamp of sample values

### 4. Mathematical Functions
- `abs()`, `ceil()`, `floor()`, `round()` - Basic math
- `clamp_max()`, `clamp_min()` - Value clamping
- `ln()`, `log2()`, `log10()`, `exp()`, `sqrt()` - Logarithmic/exponential
- `sin()`, `cos()`, `tan()`, `asin()`, `acos()`, `atan()`, `atan2()` - Trigonometric

### 5. Histogram Functions
- `histogram_quantile()` - Calculate quantiles from histogram buckets
- `histogram_count()` - Count of observations
- `histogram_sum()` - Sum of observations

### 6. Label Functions
- `label_replace()` - Replace label values
- `label_join()` - Join label values

### 7. Vector Functions
- `sort()`, `sort_desc()` - Sort vectors
- `topk()`, `bottomk()` - Top/bottom K elements

### 8. Time Range Functions
- `changes()` - Number of value changes
- `resets()` - Number of counter resets
- `absent()`, `absent_over_time()` - Check for missing data

### 9. Predictive Functions
- `predict_linear()` - Linear regression prediction
- `holt_winters()` - Holt-Winters forecasting

### 10. Day/Time Functions
- `day_of_month()`, `day_of_week()`, `days_in_month()`
- `hour()`, `minute()`, `month()`, `year()`

### 11. String Functions
- `strlen()` - String length
- `str_replace()` - Replace string patterns

### 12. Boolean Functions
- `bool()` - Convert to boolean
- `scalar()` - Convert vector to scalar

### Function Examples

```promql
# Aggregation with grouping
sum by (job) (http_requests_total)

# Rate calculation
rate(http_requests_total[5m])

# Mathematical operations
abs(temperature_celsius)
ceil(memory_usage_bytes / 1024)

# Histogram quantiles
histogram_quantile(0.95, rate(http_request_duration_seconds_bucket[5m]))

# Label manipulation
label_replace(up, "instance", "$1", "instance", "(.*):.*")

# Vector operations
topk(5, http_requests_total)
sort_desc(rate(http_requests_total[5m]))

# Time-based queries
hour() < 9 or hour() > 17  # Business hours

# Predictive analysis
predict_linear(disk_usage_bytes[1h], 4*3600)
```

## Listing Jobs and Targets

### List All Jobs
```promql
# List all unique job labels
group by (job) (up)

# List all jobs with their status
up

# List only jobs that are up
up == 1

# List only jobs that are down
up == 0

# Count targets per job
count by (job) (up)
```

### Web UI Methods
1. **Targets Page**: `http://localhost:9090/targets` - Shows all configured targets
2. **Graph Page**: `http://localhost:9090/graph` - Run PromQL queries
3. **Status Page**: `http://localhost:9090/status` - View configuration

### API Methods
```bash
# Get all targets
curl http://localhost:9090/api/v1/targets

# Get configuration
curl http://localhost:9090/api/v1/status/config
```

## Grafana to Prometheus Query Transformation

When Grafana queries Prometheus for time ranges, it transforms queries:

### Query Transformation Examples

**Grafana Query:**
```promql
rate(http_requests_total[5m])
```

**Prometheus API Call:**
```bash
GET /api/v1/query_range
?query=rate(http_requests_total[5m])
&start=2024-01-13T10:00:00Z
&end=2024-01-15T10:00:00Z
&step=15s
```

### Time Range Parameters

- **start**: Start time (e.g., 2 days ago)
- **end**: End time (now)
- **step**: Resolution based on time range
  - 2 days: 15s
  - 1 week: 1m
  - 1 month: 5m
  - 1 year: 1h

### Complete Example

**Grafana Dashboard:**
```promql
sum(rate(http_requests_total[5m])) by (job)
```

**Actual HTTP Request:**
```bash
curl "http://prometheus:9090/api/v1/query_range" \
  -G \
  --data-urlencode 'query=sum(rate(http_requests_total[5m])) by (job)' \
  --data-urlencode 'start=2024-01-13T10:00:00Z' \
  --data-urlencode 'end=2024-01-15T10:00:00Z' \
  --data-urlencode 'step=15s'
```

## Configuration

### prometheus.yml Structure

```yaml
global:
  scrape_interval: 15s      # How often to scrape targets
  evaluation_interval: 15s   # How often to evaluate rules

rule_files:
  - "alerts.yml"             # Alert rules

scrape_configs:
  - job_name: 'prometheus'
    static_configs:
      - targets: ['localhost:9090']
```

### Service Discovery

Prometheus supports various service discovery mechanisms:
- Static configuration
- DNS-based discovery
- Kubernetes service discovery
- Consul, etcd, and more

## Alerting

### Alert Rules

```yaml
groups:
  - name: example
    rules:
      - alert: HighErrorRate
        expr: rate(http_requests_total{status=~"5.."}[5m]) > 0.1
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "High error rate detected"
```

### Alert States
- **Inactive**: The condition is not met
- **Pending**: The condition is met but not for the required duration
- **Firing**: The condition has been met for the required duration

## Best Practices

1. **Use meaningful metric names**: Follow naming conventions
2. **Use labels effectively**: Don't create high-cardinality labels
3. **Set appropriate scrape intervals**: Balance between data freshness and resource usage
4. **Use recording rules**: Pre-compute expensive queries
5. **Monitor your monitoring**: Set up alerts for Prometheus itself

## Common Use Cases

1. **Application Metrics**: Track business logic, performance, and errors
2. **Infrastructure Metrics**: Monitor servers, databases, and networks
3. **SLA Monitoring**: Track availability and performance targets
4. **Capacity Planning**: Understand resource usage trends
