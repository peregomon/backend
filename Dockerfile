FROM python:3.15-slim
WORKDIR /app
COPY requirements.txt main.py ./
RUN pip install --no-cache-dir --timeout 100 -i https://repo.huaweicloud.com/repository/pypi/simple -r requirements.txt #зеркало
ENV DATA_FILE=/app/data/data.txt
EXPOSE 5000
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "5000"]