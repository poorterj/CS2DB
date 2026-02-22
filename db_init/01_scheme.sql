-- This script runs automatically on the first boot
CREATE TABLE IF NOT EXISTS sensor_data (
    time        TIMESTAMPTZ       NOT NULL,
    sensor_id   INTEGER           NOT NULL,
    cpu_usage   DOUBLE PRECISION  NULL,
    temp_c      DOUBLE PRECISION  NULL
);

-- Convert to hypertable (with a check to avoid errors if already converted)
SELECT create_hypertable('sensor_data', 'time', if_not_exists => TRUE);