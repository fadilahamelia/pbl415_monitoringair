function buildHistoryPoints(period) {
  const histories = {
    '1h': [
      { label: '10:00', turbidity: 3.0 },
      { label: '10:10', turbidity: 2.8 },
      { label: '10:20', turbidity: 2.7 },
      { label: '10:30', turbidity: 2.6 },
      { label: '10:40', turbidity: 2.5 },
      { label: '10:50', turbidity: 2.4 },
    ],
    '6h': [
      { label: '06:00', turbidity: 3.4 },
      { label: '07:00', turbidity: 3.2 },
      { label: '08:00', turbidity: 3.1 },
      { label: '09:00', turbidity: 2.9 },
      { label: '10:00', turbidity: 2.8 },
      { label: '11:00', turbidity: 2.7 },
      { label: '12:00', turbidity: 2.5 },
      { label: '13:00', turbidity: 2.4 },
    ],
    '24h': [
      { label: '00:00', turbidity: 3.2 },
      { label: '02:00', turbidity: 3.0 },
      { label: '04:00', turbidity: 2.9 },
      { label: '06:00', turbidity: 2.8 },
      { label: '08:00', turbidity: 2.9 },
      { label: '10:00', turbidity: 2.7 },
      { label: '12:00', turbidity: 2.6 },
      { label: '14:00', turbidity: 2.5 },
      { label: '16:00', turbidity: 2.6 },
      { label: '18:00', turbidity: 2.4 },
      { label: '20:00', turbidity: 2.5 },
      { label: '22:00', turbidity: 2.4 },
    ],
  };

  return histories[period] || histories['24h'];
}

function resolvePeriod(period) {
  const normalized = String(period || '24h').toLowerCase();
  if (normalized === '1h' || normalized === '6h' || normalized === '24h') {
    return normalized;
  }
  return '24h';
}

function getLatestDashboard(period) {
  const resolvedPeriod = resolvePeriod(period);

  return {
    period: resolvedPeriod,
    updatedLabel: 'UPDATE 1M AGO',
    warning: {
      title: 'TDS mendekati batas atas (350 ppm)',
      subtitle: 'Pantau perkembangan',
      level: 'warning',
    },
    metrics: {
      turbidity: {
        value: 2.4,
        unit: 'NTU',
        status: 'Jernih',
        statusLevel: 'good',
        trend: '-0.2',
        trendUp: false,
      },
      ph: {
        value: 7.2,
        unit: '',
        status: 'Normal',
        statusLevel: 'good',
        trend: 'Stabil',
        trendUp: true,
      },
      tds: {
        value: 312,
        unit: 'ppm',
        status: 'Sedang',
        statusLevel: 'warning',
        trend: '+12',
        trendUp: true,
      },
      temperature: {
        value: 26.8,
        unit: '°C',
        status: 'Normal',
        statusLevel: 'good',
        trend: 'Stabil',
        trendUp: false,
      },
    },
    currentCondition: 'Kondisi air saat ini stabil dan masih dalam pantauan.',
  };
}

function getSensorHistory(period) {
  const resolvedPeriod = resolvePeriod(period);
  const baseHistory = buildHistoryPoints(resolvedPeriod);

  return {
    period: resolvedPeriod,
    points: baseHistory.map((item, index) => ({
      label: item.label,
      x: index,
      y: item.turbidity,
    })),
  };
}

function getDeviceStatus() {
  return {
    name: 'ESP32 DevKit V1',
    ip: '192.168.1.100',
    online: true,
    sensors: [
      { name: 'Sensor Turbidity', online: true },
      { name: 'Sensor pH', online: true },
      { name: 'Sensor TDS', online: true },
      { name: 'Sensor Suhu', online: true },
    ],
  };
}

module.exports = {
  getLatestDashboard,
  getSensorHistory,
  getDeviceStatus,
};