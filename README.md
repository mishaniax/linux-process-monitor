# Скрипт мониторинга процесса 'test'

## Порядок установки и запуска

1.  **Скопируйте скрипт и сделайте его исполняемым:**
    ```bash
    sudo cp monitor_test.sh /usr/local/bin/monitor_test.sh
    sudo chmod +x /usr/local/bin/monitor_test.sh
    ```

2.  **Создайте лог-файл:**
    ```bash
    sudo touch /var/log/monitoring.log
    ```

3.  **Скопируйте юниты Systemd:**
    ```bash
    sudo cp monitoring-test.service /etc/systemd/system/monitoring-test.service
    sudo cp monitoring-test.timer /etc/systemd/system/monitoring-test.timer
    ```

4.  **Скопируйте конфигурацию ротации логов:**
    ```bash
    sudo cp monitoring.logrotate /etc/logrotate.d/monitoring
    ```

5.  **Перезагрузите демона Systemd и активируйте таймер:**
    ```bash
    sudo systemctl daemon-reload
    sudo systemctl enable --now monitoring-test.timer
    ```

## Проверка

* **Проверить, что таймер активен:**
    ```bash
    systemctl list-timers
    ```

* **Наблюдать за логом:**
    ```bash
    tail -f /var/log/monitoring.log
    ```
