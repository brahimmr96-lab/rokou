import os


BASE_URL = os.getenv("BASE_URL", "")
USERNAME = os.getenv("USERNAME", "")
PASSWORD = os.getenv("PASSWORD", "")
BROWSER = os.getenv("BROWSER", "chrome")
SUCCESS_MESSAGE = os.getenv("SUCCESS_MESSAGE", "css=[role='alert']")
