from sqlalchemy import create_engine

DB_USER = "root"
DB_PASSWORD = "abinaya"
DB_HOST = "localhost"
DB_NAME = "hospital_analytics"

engine = create_engine(
    f"mysql+pymysql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}/{DB_NAME}"
)
