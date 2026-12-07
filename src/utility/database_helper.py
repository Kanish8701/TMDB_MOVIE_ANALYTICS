import mysql.connector
from config.database import db_config


def get_connection():
    conn = mysql.connector(**db_config)
    return conn
