# Prometheus & Grafana Learning Environment

This repository contains a complete learning environment for Prometheus and Grafana monitoring.

## What You'll Learn

### Prometheus
- **Metrics Collection**: How Prometheus scrapes metrics from applications
- **PromQL**: Query language for time-series data
- **Service Discovery**: Automatic discovery of targets
- **Alerting**: Setting up alert rules and notifications
- **Storage**: Time-series database concepts

### Grafana
- **Dashboards**: Creating beautiful visualizations
- **Data Sources**: Connecting to Prometheus and other sources
- **Panels**: Different types of charts and graphs
- **Templating**: Dynamic dashboards with variables
- **Alerting**: Visual alerting and notifications

## Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Sample App    │───▶│   Prometheus    │───▶│    Grafana      │
│  (Node.js)      │    │   (Metrics DB)  │    │  (Dashboards)   │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

## Quick Start

1. **Start the monitoring stack:**
   ```bash
   docker-compose up -d
   ```

2. **Access the services:**
   - Prometheus: http://localhost:9090
   - Grafana: http://localhost:3000 (admin/admin)
   - Sample App: http://localhost:3001

3. **Explore the dashboards:**
   - Import the provided dashboard JSON files
   - Experiment with different queries and visualizations

## Learning Path

### Phase 1: Basic Metrics
- Understanding metric types (Counter, Gauge, Histogram, Summary)
- Basic PromQL queries
- Simple Grafana panels

### Phase 2: Advanced Monitoring
- Custom metrics in applications
- Service discovery
- Alerting rules

### Phase 3: Production Patterns
- High availability setup
- Scaling considerations
- Best practices

## Files Structure

```
├── docker-compose.yml          # Complete monitoring stack
├── prometheus/
│   ├── prometheus.yml         # Prometheus configuration
│   └── alerts.yml            # Alert rules
├── grafana/
│   ├── dashboards/           # Dashboard definitions
│   └── provisioning/         # Data sources and dashboards
├── sample-app/               # Node.js application with metrics
└── docs/                     # Learning materials
```

## Next Steps

1. Start with the basic setup
2. Explore the sample metrics
3. Create your first dashboard
4. Experiment with PromQL queries
5. Set up alerting rules
