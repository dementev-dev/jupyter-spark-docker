Вариант all-spark-notebook с поддержкой spark, scala и предварительно настроенным окружением

Построен на основе https://jupyter-docker-stacks.readthedocs.io/en/latest/using/selecting.html#jupyter-all-spark-notebook

Показывает пример кастомизации образа

Для запуска использовать команду `docker compose up`
Для остановки достаточно нажать ctrl-c или docker compose down

Папка work внутри jupyter lab маппится на папку notebooks

Реализоварн пример - можно добавить свои ключи и подключаться по ssh к другим системам, например к gitlab.

Внутри Dockerfile закомментированиы блоки, показывающие примеры установки дополнительных пакетов в контейнер.

Открывать Jupyter Lab по url: http://localhost:8898/lab
Spark UI: http://localhost:6040/
