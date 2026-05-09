function resolvePeriod(period) {
  const normalized = String(period || '24h').toLowerCase();
  if (normalized === '1h' || normalized === '6h' || normalized === '24h') {
    return normalized;
  }
  return '24h';
}

const telemetryReadings = [];
const MAX_READINGS = 1000;
const HISTORY_WINDOW_MS = {
  '1h': 60 * 60 * 1000,
  '6h': 6 * 60 * 60 * 1000,
  '24h': 24 * 60 * 60 * 1000,
};

function toNumber(value) {
  if (value === null || value === undefined || value === '') {
    return null;
  }

  const parsed = Number(value);
  return Number.isFinite(parsed) ? parsed : null;
}

function formatTimeLabel(timestamp) {
  const date = new Date(timestamp);

  if (Number.isNaN(date.getTime())) {
    return '--:--';
  }

  return date.toLocaleTimeString('en-GB', {
    hour: '2-digit',
    minute: '2-digit',
    hour12: false,
  });
}

function formatTrendValue(value) {
  if (!Number.isFinite(value) || value === 0) {
    return 'Stabil';
  }

  const formatted = Math.abs(value).toFixed(1).replace(/\.0$/, '');
  return `${value > 0 ? '+' : '-'}${formatted}`;
}

function classifyTurbidity(value) {
  if (!Number.isFinite(value)) {
    return { status: 'Tidak diketahui', statusLevel: 'warning' };
  }

  if (value <= 5) {
    return { status: 'Jernih', statusLevel: 'good' };
  }

  if (value <= 10) {
    return { status: 'Sedang', statusLevel: 'warning' };
  }

  return { status: 'Keruh', statusLevel: 'danger' };
}

function classifyPh(value) {
  if (!Number.isFinite(value)) {
    return { status: 'Tidak diketahui', statusLevel: 'warning' };
  }

  if (value >= 6.5 && value <= 8.5) {
    return { status: 'Normal', statusLevel: 'good' };
  }

  return { status: 'Perlu dicek', statusLevel: 'warning' };
}

function classifyTds(value) {
  if (!Number.isFinite(value)) {
    return { status: 'Tidak diketahui', statusLevel: 'warning' };
  }

  if (value < 300) {
    return { status: 'Baik', statusLevel: 'good' };
  }

  if (value < 350) {
    return { status: 'Sedang', statusLevel: 'warning' };
  }

  return { status: 'Tinggi', statusLevel: 'danger' };
}

function classifyTemperature(value) {
  if (!Number.isFinite(value)) {
    return { status: 'Tidak diketahui', statusLevel: 'warning' };
  }

  if (value >= 24 && value <= 30) {
    return { status: 'Normal', statusLevel: 'good' };
  }

  return { status: 'Perlu dicek', statusLevel: 'warning' };
}

function getMetricValue(reading, key, fallback) {
  const value = reading ? reading[key] : null;
  return Number.isFinite(value) ? value : fallback;
}

function recordTelemetry(payload = {}) {
  const entry = {
    deviceId: String(payload.deviceId || 'unknown-device'),
    turbidity: toNumber(payload.turbidity),
    ph: toNumber(payload.ph),
    tds: toNumber(payload.tds),
    temperature: toNumber(payload.temperature),
    timestamp: payload.timestamp || new Date().toISOString(),
    receivedAt: new Date().toISOString(),
  };

  const hasValue = [entry.turbidity, entry.ph, entry.tds, entry.temperature]
    .some((value) => Number.isFinite(value));

  if (!hasValue) {
    return null;
  }

  telemetryReadings.push(entry);

  if (telemetryReadings.length > MAX_READINGS) {
    telemetryReadings.splice(0, telemetryReadings.length - MAX_READINGS);
  }

  return entry;
}

function getLatestReading() {
  return telemetryReadings[telemetryReadings.length - 1] || null;
}

function getPreviousReading() {
  return telemetryReadings[telemetryReadings.length - 2] || null;
}

function getReadingsInWindow(period) {
  const resolvedPeriod = resolvePeriod(period);
  const windowMs = HISTORY_WINDOW_MS[resolvedPeriod];
  const now = Date.now();

  return telemetryReadings.filter((reading) => {
    const timestamp = new Date(reading.timestamp).getTime();
    return Number.isFinite(timestamp) && now - timestamp <= windowMs;
  });
}

function getLatestDashboard(period) {
  const resolvedPeriod = resolvePeriod(period);
  const latestReading = getLatestReading();
  const previousReading = getPreviousReading();

  if (!latestReading) {
    return {
      period: resolvedPeriod,
      updatedLabel: null,
      warning: null,
      metrics: {
        turbidity: null,
        ph: null,
        tds: null,
        temperature: null,
      },
      currentCondition: 'Belum ada data sensor yang masuk dari ESP.',
    };
  }

  const turbidity = getMetricValue(latestReading, 'turbidity', 2.4);
  const ph = getMetricValue(latestReading, 'ph', 7.2);
  const tds = getMetricValue(latestReading, 'tds', 312);
  const temperature = getMetricValue(latestReading, 'temperature', 26.8);
  const previousTurbidity = getMetricValue(previousReading, 'turbidity', turbidity);
  const previousPh = getMetricValue(previousReading, 'ph', ph);
  const previousTds = getMetricValue(previousReading, 'tds', tds);
  const previousTemperature = getMetricValue(previousReading, 'temperature', temperature);
  const latestTimestamp = new Date(latestReading.timestamp);
  const isTimestampValid = !Number.isNaN(latestTimestamp.getTime());
  const updatedLabel = isTimestampValid
    ? `UPDATED ${latestTimestamp.toLocaleTimeString('en-GB', { hour: '2-digit', minute: '2-digit', hour12: false })}`
    : 'UPDATED JUST NOW';
  const warningLevel = classifyTds(tds).statusLevel;
  const currentConditionParts = [];

  if (Number.isFinite(turbidity)) {
    currentConditionParts.push(`Kekeruhan ${turbidity.toFixed(1)} NTU`);
  }

  if (Number.isFinite(ph)) {
    currentConditionParts.push(`pH ${ph.toFixed(1)}`);
  }

  if (Number.isFinite(tds)) {
    currentConditionParts.push(`TDS ${Math.round(tds)} ppm`);
  }

  if (Number.isFinite(temperature)) {
    currentConditionParts.push(`Suhu ${temperature.toFixed(1)}°C`);
  }

  return {
    period: resolvedPeriod,
    updatedLabel,
    warning: {
      title: warningLevel === 'danger' ? 'TDS melewati batas aman' : 'TDS mendekati batas atas (350 ppm)',
      subtitle: warningLevel === 'danger' ? 'Perlu tindakan segera' : 'Pantau perkembangan',
      level: warningLevel,
    },
    metrics: {
      turbidity: {
        value: turbidity,
        unit: 'NTU',
        ...classifyTurbidity(turbidity),
        trend: formatTrendValue(turbidity - previousTurbidity),
        trendUp: turbidity >= previousTurbidity,
      },
      ph: {
        value: ph,
        unit: '',
        ...classifyPh(ph),
        trend: formatTrendValue(ph - previousPh),
        trendUp: ph >= previousPh,
      },
      tds: {
        value: tds,
        unit: 'ppm',
        ...classifyTds(tds),
        trend: formatTrendValue(tds - previousTds),
        trendUp: tds >= previousTds,
      },
      temperature: {
        value: temperature,
        unit: '°C',
        ...classifyTemperature(temperature),
        trend: formatTrendValue(temperature - previousTemperature),
        trendUp: temperature >= previousTemperature,
      },
    },
    currentCondition: currentConditionParts.length
      ? `Kondisi air saat ini: ${currentConditionParts.join(', ')}.`
      : 'Kondisi air saat ini stabil dan masih dalam pantauan.',
  };
}

function getSensorHistory(period) {
  const resolvedPeriod = resolvePeriod(period);
  const readingsInWindow = getReadingsInWindow(resolvedPeriod);

  if (readingsInWindow.length === 0) {
    return {
      period: resolvedPeriod,
      points: [],
    };
  }

  const turbidityReadings = readingsInWindow
    .filter((reading) => Number.isFinite(reading.turbidity))
    .slice(-12);

  return {
    period: resolvedPeriod,
    points: turbidityReadings.map((reading, index) => ({
      label: formatTimeLabel(reading.timestamp),
      x: index,
      y: reading.turbidity,
    })),
  };
}

function getDeviceStatus() {
  const latestReading = getLatestReading();
  const latestTimestamp = latestReading ? new Date(latestReading.timestamp) : null;
  const isOnline = latestTimestamp && !Number.isNaN(latestTimestamp.getTime())
    ? Date.now() - latestTimestamp.getTime() <= 5 * 60 * 1000
    : true;

  return {
    name: latestReading?.deviceId || 'ESP32 DevKit V1',
    ip: '192.168.1.100',
    online: isOnline,
    lastSeen: latestReading ? latestReading.timestamp : null,
    sensors: [
      { name: 'Sensor Turbidity', online: Number.isFinite(latestReading?.turbidity) },
      { name: 'Sensor pH', online: Number.isFinite(latestReading?.ph) },
      { name: 'Sensor TDS', online: Number.isFinite(latestReading?.tds) },
      { name: 'Sensor Suhu', online: Number.isFinite(latestReading?.temperature) },
    ],
  };
}

module.exports = {
  recordTelemetry,
  getLatestReading,
  getLatestDashboard,
  getSensorHistory,
  getDeviceStatus,
};