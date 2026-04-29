class DashboardOverview {
  final DashboardLatest latest;
  final List<DashboardHistoryPoint> history;
  final DeviceStatus device;

  const DashboardOverview({
    required this.latest,
    required this.history,
    required this.device,
  });

  factory DashboardOverview.fromResponses({
    required Map<String, dynamic> latestJson,
    required Map<String, dynamic> historyJson,
    required Map<String, dynamic> deviceJson,
  }) {
    return DashboardOverview(
      latest: DashboardLatest.fromJson(latestJson),
      history: (historyJson['points'] as List<dynamic>)
          .map((item) => DashboardHistoryPoint.fromJson(item as Map<String, dynamic>))
          .toList(),
      device: DeviceStatus.fromJson(deviceJson),
    );
  }
}

class DashboardLatest {
  final String period;
  final String updatedLabel;
  final DashboardWarning warning;
  final Map<String, MetricSnapshot> metrics;
  final String currentCondition;

  const DashboardLatest({
    required this.period,
    required this.updatedLabel,
    required this.warning,
    required this.metrics,
    required this.currentCondition,
  });

  factory DashboardLatest.fromJson(Map<String, dynamic> json) {
    final metricsJson = json['metrics'] as Map<String, dynamic>;

    return DashboardLatest(
      period: json['period'] as String? ?? '24h',
      updatedLabel: json['updatedLabel'] as String? ?? 'UPDATE 1M AGO',
      warning: DashboardWarning.fromJson(json['warning'] as Map<String, dynamic>),
      currentCondition: json['currentCondition'] as String? ?? '',
      metrics: {
        'turbidity': MetricSnapshot.fromJson(metricsJson['turbidity'] as Map<String, dynamic>),
        'ph': MetricSnapshot.fromJson(metricsJson['ph'] as Map<String, dynamic>),
        'tds': MetricSnapshot.fromJson(metricsJson['tds'] as Map<String, dynamic>),
        'temperature': MetricSnapshot.fromJson(metricsJson['temperature'] as Map<String, dynamic>),
      },
    );
  }
}

class DashboardWarning {
  final String title;
  final String subtitle;
  final String level;

  const DashboardWarning({
    required this.title,
    required this.subtitle,
    required this.level,
  });

  factory DashboardWarning.fromJson(Map<String, dynamic> json) {
    return DashboardWarning(
      title: json['title'] as String? ?? '',
      subtitle: json['subtitle'] as String? ?? '',
      level: json['level'] as String? ?? 'info',
    );
  }
}

class MetricSnapshot {
  final double value;
  final String unit;
  final String status;
  final String statusLevel;
  final String trend;
  final bool trendUp;

  const MetricSnapshot({
    required this.value,
    required this.unit,
    required this.status,
    required this.statusLevel,
    required this.trend,
    required this.trendUp,
  });

  factory MetricSnapshot.fromJson(Map<String, dynamic> json) {
    return MetricSnapshot(
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String? ?? '',
      status: json['status'] as String? ?? '',
      statusLevel: json['statusLevel'] as String? ?? 'good',
      trend: json['trend'] as String? ?? '',
      trendUp: json['trendUp'] as bool? ?? false,
    );
  }
}

class DashboardHistoryPoint {
  final String label;
  final double x;
  final double y;

  const DashboardHistoryPoint({
    required this.label,
    required this.x,
    required this.y,
  });

  factory DashboardHistoryPoint.fromJson(Map<String, dynamic> json) {
    return DashboardHistoryPoint(
      label: json['label'] as String? ?? '',
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
    );
  }
}

class DeviceStatus {
  final String name;
  final String ip;
  final bool online;
  final List<SensorStatus> sensors;

  const DeviceStatus({
    required this.name,
    required this.ip,
    required this.online,
    required this.sensors,
  });

  factory DeviceStatus.fromJson(Map<String, dynamic> json) {
    return DeviceStatus(
      name: json['name'] as String? ?? '',
      ip: json['ip'] as String? ?? '',
      online: json['online'] as bool? ?? false,
      sensors: (json['sensors'] as List<dynamic>)
          .map((item) => SensorStatus.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}

class SensorStatus {
  final String name;
  final bool online;

  const SensorStatus({
    required this.name,
    required this.online,
  });

  factory SensorStatus.fromJson(Map<String, dynamic> json) {
    return SensorStatus(
      name: json['name'] as String? ?? '',
      online: json['online'] as bool? ?? false,
    );
  }
}