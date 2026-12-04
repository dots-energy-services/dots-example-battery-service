FROM python:3.14

RUN mkdir /app/
WORKDIR /app

COPY src/ExampleBatteryService ./src/ExampleBatteryService
COPY pyproject.toml ./
COPY README.md ./

RUN pip install ./
RUN mkdir /opt/helics && curl -fsSL https://github.com/GMLC-TDC/HELICS/releases/download/v3.7.0/Helics-shared-3.7.0-Linux-x86_64.tar.gz | tar -xz --strip-components=1 -C /opt/helics && \
    PYHELICS_INSTALL=/opt/helics
ENTRYPOINT ["python3", "src/ExampleBatteryService/examplebatteryservice.py"]
