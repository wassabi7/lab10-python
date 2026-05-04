import psycopg2
from psycopg2 import Error
import pandas as pd

def connect_db():
    try:
        conn = psycopg2.connect(
            host="localhost",
            database="supply_db",
            user="admin",
            password="admin123",
            port="5432"
        )
        print("✅ Успішне підключення до PostgreSQL!")
        return conn
    except Error as e:
        print(f"Помилка підключення: {e}")
        return None


def show_table(conn, table_name):
    try:
        df = pd.read_sql(f"SELECT * FROM {table_name};", conn)
        print(f"\n=== Таблиця: {table_name.upper()} ===")
        print(df.to_string(index=False))
    except Exception as e:
        print(f"Помилка читання таблиці {table_name}: {e}")


def main():
    conn = connect_db()
    if not conn:
        return

    print("\n" + "="*60)
    print("ДАНІ З БАЗИ")
    print("="*60)

    show_table(conn, "suppliers")
    show_table(conn, "materials")
    show_table(conn, "supplies")

    queries = {
        "Поставки до 3 днів": """
            SELECT s.supply_id, sup.company_name, m.material_name, s.delivery_days, s.quantity 
            FROM supplies s
            JOIN suppliers sup ON s.supplier_id = sup.supplier_id
            JOIN materials m ON s.material_id = m.material_id
            WHERE s.delivery_days <= 3;
        """,
        "Сума по кожній поставці": """
            SELECT s.supply_id, m.material_name, s.quantity, m.price, 
                   (s.quantity * m.price) as total_cost
            FROM supplies s
            JOIN materials m ON s.material_id = m.material_id;
        """
    }

    for name, query in queries.items():
        print(f"\n=== {name} ===")
        try:
            df = pd.read_sql(query, conn)
            print(df.to_string(index=False))
        except Exception as e:
            print(f"Помилка: {e}")

    conn.close()
    print("\nOk")


if __name__ == "__main__":
    main()