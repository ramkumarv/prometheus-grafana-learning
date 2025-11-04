# Learning Exercises

## Phase 1: Basic Setup and Exploration

### Exercise 1: Start the Environment
1. Navigate to the project directory
2. Run `docker-compose up -d`
3. Wait for all services to start
4. Verify all services are running:
   - Prometheus: http://localhost:9090
   - Grafana: http://localhost:3000
   - Sample App: http://localhost:3001

### Exercise 2: Explore Prometheus
1. Open Prometheus UI
2. Go to Status → Targets
3. Verify all targets are UP
4. Go to Graph tab
5. Try these queries:
   ```promql
   up
   rate(http_requests_total[5m])
   active_connections
   ```

### Exercise 3: Explore Grafana
1. Open Grafana UI
2. Login with admin/admin
3. Go to Dashboards
4. Open the "Sample App Dashboard"
5. Explore different panels and time ranges

## Phase 2: Understanding Metrics

### Exercise 4: Metric Types
1. In Prometheus, query these metrics and understand their types:
   ```promql
   # Counter - always increasing
   http_requests_total
   
   # Gauge - can go up and down
   active_connections
   
   # Histogram - for durations
   http_request_duration_seconds_bucket
   
   # Summary - for quantiles
   go_gc_duration_seconds
   ```

### Exercise 5: PromQL Practice
Try these queries and understand what they do:

```promql
# Rate of requests per second
rate(http_requests_total[5m])

# Error rate
rate(http_requests_total{status=~"5.."}[5m]) / rate(http_requests_total[5m])

# 95th percentile response time
histogram_quantile(0.95, rate(http_request_duration_seconds_bucket[5m]))

# Top 5 endpoints by request rate
topk(5, rate(http_requests_total[5m]))

# Sum by method
sum by (method) (rate(http_requests_total[5m]))
```

## Phase 3: Creating Dashboards

### Exercise 6: Create Your First Dashboard
1. In Grafana, create a new dashboard
2. Add a time series panel
3. Query: `rate(http_requests_total[5m])`
4. Configure the panel:
   - Title: "Request Rate"
   - Unit: reqps
   - Legend: Show

### Exercise 7: Multiple Panels
Create a dashboard with these panels:

1. **Request Rate by Method**
   - Query: `sum by (method) (rate(http_requests_total[5m]))`
   - Type: Time series

2. **Error Rate**
   - Query: `rate(http_requests_total{status=~"5.."}[5m]) / rate(http_requests_total[5m])`
   - Type: Time series

3. **Active Connections**
   - Query: `active_connections`
   - Type: Stat

4. **Response Time Percentiles**
   - Query: `histogram_quantile(0.95, rate(http_request_duration_seconds_bucket[5m]))`
   - Type: Time series

### Exercise 8: Dashboard Variables
1. Create a dashboard variable for "method"
2. Query: `label_values(http_requests_total, method)`
3. Use the variable in queries: `rate(http_requests_total{method="$method"}[5m])`

## Phase 4: Advanced Features

### Exercise 9: Alerting
1. In Prometheus, check the alerts page
2. Generate some load on the sample app
3. Trigger the slow endpoint: http://localhost:3001/api/slow
4. Observe how alerts change state

### Exercise 10: Custom Metrics
1. Look at the sample app code
2. Understand how metrics are created
3. Add a new custom metric to the app
4. Create a dashboard panel for your new metric

### Exercise 11: Recording Rules
1. In Prometheus, go to Status → Rules
2. Create a recording rule for a complex query
3. Use the recorded metric in Grafana

## Phase 5: Production Patterns

### Exercise 12: Service Discovery
1. Modify the Prometheus configuration to use file-based service discovery
2. Add new targets dynamically
3. Observe how Prometheus discovers them

### Exercise 13: High Availability
1. Set up multiple Prometheus instances
2. Configure federation
3. Understand the trade-offs

### Exercise 14: Monitoring Best Practices
1. Create a comprehensive monitoring strategy
2. Design dashboards for different audiences:
   - Operations team
   - Development team
   - Business stakeholders

## Challenge Exercises

### Challenge 1: Business Metrics Dashboard
Create a dashboard that shows:
- User registration rate
- Feature usage statistics
- Revenue metrics
- Customer satisfaction scores

### Challenge 2: SLO Monitoring
Set up monitoring for:
- Availability (99.9% uptime)
- Performance (95th percentile < 500ms)
- Error rate (< 0.1%)

### Challenge 3: Capacity Planning
Create dashboards for:
- Resource utilization trends
- Growth projections
- Scaling recommendations

## Troubleshooting Exercises

### Exercise 15: Debug Missing Metrics
1. Stop the sample app
2. Observe how Prometheus handles the missing target
3. Restart the app and see how metrics resume

### Exercise 16: Query Optimization
1. Create a complex query that's slow
2. Use recording rules to optimize it
3. Compare performance before and after

### Exercise 17: Alert Tuning
1. Create an alert that fires too often
2. Tune the threshold and duration
3. Test the alert behavior

## Next Steps

After completing these exercises, you should be able to:
1. Set up Prometheus and Grafana from scratch
2. Write effective PromQL queries
3. Create meaningful dashboards
4. Set up alerting rules
5. Understand monitoring best practices

Continue learning by:
1. Exploring more data sources
2. Learning about advanced Grafana features
3. Understanding Prometheus federation
4. Implementing monitoring in your own applications
