#!/bin/bash

# Generate Prometheus API URLs for browser use

# Get current timestamps
START_TIME=$(date -v-1H -u +%Y-%m-%dT%H:%M:%SZ)
END_TIME=$(date -u +%Y-%m-%dT%H:%M:%SZ)

echo "=== Prometheus API URLs for Browser ==="
echo "Time Range: $START_TIME to $END_TIME"
echo ""

echo "1. All Jobs Status:"
echo "http://localhost:9090/api/v1/query_range?query=up&start=$START_TIME&end=$END_TIME&step=15s"
echo ""

echo "2. Sample App Request Rate:"
echo "http://localhost:9090/api/v1/query_range?query=rate(http_requests_total[5m])&start=$START_TIME&end=$END_TIME&step=15s"
echo ""

echo "3. All Available Metrics:"
echo "http://localhost:9090/api/v1/query_range?query={__name__=~".+"}&start=$START_TIME&end=$END_TIME&step=15s"
echo ""

echo "4. Health Check Rate:"
echo "http://localhost:9090/api/v1/query_range?query=rate(http_requests_total{route=\"/health\"}[5m])&start=$START_TIME&end=$END_TIME&step=15s"
echo ""

echo "5. Metrics Scraping Rate:"
echo "http://localhost:9090/api/v1/query_range?query=rate(http_requests_total{route=\"/metrics\"}[5m])&start=$START_TIME&end=$END_TIME&step=15s"

