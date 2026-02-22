import psycopg2
import time
import random
from datetime import datetime

# Connection details using the Docker service name 'db'
DB_PARAMS = {
    "host": "db",
    "database": "cs2db",
    "user": "postgres",
    "password": "password123"
}

def run_test():
    try:
        # 1. Connect to the database
        conn = psycopg2.connect(**DB_PARAMS)
        cur = conn.cursor()
        print("--- Successfully connected to TimescaleDB ---")

        # 2. Insert 5 rows of random data
        print("Inserting random sensor data...")
        for i in range(5):
            current_time = datetime.now()
            sensor_id = 1
            cpu_val = random.uniform(20.0, 80.0)
            temp_val = random.uniform(30.0, 70.0)
            
            cur.execute(
                "INSERT INTO sensor_data (time, sensor_id, cpu_usage, temp_c) VALUES (%s, %s, %s, %s)",
                (current_time, sensor_id, cpu_val, temp_val)
            )
            print(f"  > Inserted: Temp={temp_val:.2f}C at {current_time.strftime('%H:%M:%S')}")
            time.sleep(1) # Wait a second between inserts

        conn.commit()

        # 3. Read the data back out (Updated to LIMIT 10)
        print("\nReading the 10 most recent entries from Hypertable:")
        cur.execute("SELECT * FROM sensor_data ORDER BY time DESC LIMIT 10;")
        rows = cur.fetchall()

        print(f"{'Time':<20} | {'ID':<3} | {'CPU %':<7} | {'Temp C':<7}")
        print("-" * 50)
        for row in rows:
            # Formatting the output for better readability
            time_str = row[0].strftime('%Y-%m-%d %H:%M:%S')
            print(f"{time_str:<20} | {row[1]:<3} | {row[2]:<7.2f} | {row[3]:<7.2f}")

        cur.close()
        conn.close()
    
    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    run_test()