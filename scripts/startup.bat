@echo off
title Starting ELK Stack + Grafana + Prometheus

start "Elasticsearch" cmd /k "cd /d C:\Users\mayur\Desktop\elk-stack\elasticsearch-9.0.0\bin && elasticsearch.bat"
timeout /t 10

start "Kibana" cmd /k "cd /d C:\Users\mayur\Desktop\elk-stack\kibana-9.0.0\bin && kibana.bat"
timeout /t 10

start "Logstash" cmd /k "cd /d C:\Users\mayur\Desktop\elk-stack\logstash-9.0.0\bin && logstash.bat -f C:\Users\mayur\Desktop\elk-stack\logstash.conf"
timeout /t 5

start "Prometheus" cmd /k "cd /d C:\Users\mayur\Desktop\elk-stack\prometheus-3.3.0 && prometheus.exe --config.file=prometheus.yml"
timeout /t 5

start "Grafana" cmd /k "cd /d C:\Users\mayur\Desktop\elk-stack\grafana-v11.6.0\bin\windows-amd64 && grafana-server.exe"