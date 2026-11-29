import os

API_BASE_URL = os.getenv(
    "API_BASE_URL",
    "https://jsonplaceholder.typicode.com"
)

AUTH_BASE_URL = os.getenv(
    "AUTH_BASE_URL",
    "https://httpbin.org"
)

API_TOKEN = os.getenv("API_TOKEN", "test_access_token")

API_TIMEOUT = int(os.getenv("API_TIMEOUT", "10"))

API_MAX_RETRIES = int(os.getenv("API_MAX_RETRIES", "2"))
