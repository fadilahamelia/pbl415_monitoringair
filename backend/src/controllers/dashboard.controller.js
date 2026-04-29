const telemetryService = require('../services/telemetry.service');

function getLatestDashboard(req, res) {
  res.json({
    success: true,
    data: telemetryService.getLatestDashboard(req.query.period),
  });
}

module.exports = { getLatestDashboard };