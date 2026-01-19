const express = require('express');
const cors = require('cors');
const app = express();
const port = 3000;

app.use(cors());
app.use(express.json());

// Mock Data
const machineOperatorMap = {
    "M11-1020": "1201",
    "M11-1021": "1205",
    "M12-2020": "1301",
    "M12-2022": "1308",
};

const dailyData = [
    { day: "Day 1", oee: 65.3, ae: 75.3, pe: 65.3, qe: 55.3 },
    { day: "Day 2", oee: 45.3, ae: 45.3, pe: 45.3, qe: 55.3 },
    { day: "Day 3", oee: 55.3, ae: 65.3, pe: 65.3, qe: 45.3 },
];

const aggregatedDataRow = { day: "Agg.", oee: 55.3, ae: 75.3, pe: 45.3, qe: 45.3 };

// Endpoints
app.get('/api/oee', (req, res) => {
    res.json({
        timestamp: new Date().toISOString(),
        oeeName: "Partial OEE",
        shiftName: "Shift 1",
        machineId: "M11-1020", // Default or could be query param
        currentOee: 75.2,
        ae: 75.2,
        pe: 75.2,
        qe: 75.2,
        dailyData: dailyData,
        aggregatedData: [...dailyData, aggregatedDataRow]
    });
});

app.get('/api/machines', (req, res) => {
    res.json(machineOperatorMap);
});

app.listen(port, () => {
    console.log(`Backend server running at http://localhost:${port}`);
});
