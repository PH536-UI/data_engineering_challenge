FROM apache/airflow:2.7.0
USER root
RUN apt-get update && apt-get install -y --no-install-recommends \ 
    postgresql-client \ 
    && apt-get autoremove -y && apt-get clean
USER airflow

