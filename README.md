# Jupyter Spark Docker - Песочница для изучения Python и Spark

Этот проект представляет собой готовую песочницу для студентов, изучающих Python, Jupyter Notebook/Lab и Apache Spark. Всё необходимое окружение уже настроено и готово к работе в Docker-контейнере.

## 🚀 Быстрый старт

1. Убедитесь, что у вас установлены [Docker](https://docs.docker.com/get-docker/) и [Docker Compose](https://docs.docker.com/compose/install/)
2. Клонируйте репозиторий или скачайте файлы проекта
3. Выполните команду для запуска:
   ```bash
   docker compose up
   ```
4. Откройте в браузере:
   - Jupyter Lab: http://localhost:8898/lab
   - Spark UI: http://localhost:6040/

Для остановки контейнера нажмите `Ctrl+C` в терминале или выполните `docker compose down`.

## 📁 Структура проекта

- `./notebooks` — локальная папка, которая маппится в папку `work` внутри Jupyter Lab
- `./ssh-keys` — папка для ваших SSH-ключей (подключается к `~/.ssh` внутри контейнера)
- Все изменения в ноутбуках сохраняются локально и не теряются после остановки контейнера

## 🔧 Настройка окружения

### SSH-ключи

Проект поддерживает использование SSH-ключей для подключения к удаленным системам (например, GitLab):

1. Поместите ваши SSH-ключи в папку `./ssh-keys`
2. Убедитесь, что права доступа к файлам ключей корректны (обычно `600` для приватного ключа)
3. Контейнер автоматически запускает SSH-агент при старте

### Предустановленные пакеты

В образ включены дополнительные полезные утилиты:
- `openssh-client` — для работы с SSH
- `mc` — Midnight Commander для навигации по файловой системе
- `ncdu` — анализатор использования дискового пространства
- `htop` — мониторинг системных ресурсов
- `maven` — для работы с Java/Scala проектами
- `tig` — текстовый интерфейс для Git
- `language-pack-ru` — русская локализация

## 💻 Использование Jupyter Lab

Jupyter Lab доступен по адресу http://localhost:8898/lab без необходимости ввода токена. Вы можете:

- Создавать и редактировать Jupyter Notebook
- Использовать встроенный терминал
- Устанавливать дополнительные Python-пакеты через терминал (`pip install` или `mamba install`)
- Работать с файлами **только в папке `work`**, так как только они автоматически сохраняются локально. Ноутбуки, созданные вне папки `work`, будут утеряны после остановки контейнера.

## 🔥 Работа со Spark

Apache Spark уже предварительно настроен и готов к использованию. Spark UI доступен по адресу http://localhost:6040/ для мониторинга выполнения задач.

Пример базового кода для работы со Spark:

```python
from pyspark.sql import SparkSession

spark = SparkSession.builder \
    .appName("My Spark App") \
    .getOrCreate()

# Ваш код для работы со Spark
df = spark.read.csv("path/to/file.csv", header=True, inferSchema=True)
df.show()
```

## 🛠 Кастомизация Docker-образа

Вы можете легко расширить функциональность образа, отредактировав [`Dockerfile`](Dockerfile). В файле уже есть закомментированные примеры установки дополнительных пакетов:

### Установка Python-пакетов

Раскомментируйте соответствующие блоки в [`Dockerfile`](Dockerfile) для установки популярных библиотек:

- **Data Science**: catboost, xgboost, lightgbm
- **Визуализация и анализ**: plotly, shap, graphviz
- **Работа с базами данных**: psycopg2
- **Утилиты**: kaggle, lxml, html5lib

Пример раскомментирования для установки библиотек машинного обучения:
```dockerfile
RUN mamba install -c conda-forge --quiet --yes \
    catboost \
    xgboost \
    lightgbm \
    && \
    conda clean --all -f -y 
```

### Добавление собственных пакетов

Вы можете добавить свои собственные команды установки в [`Dockerfile`](Dockerfile):

```dockerfile
# Установка через pip
RUN pip install ваш-пакет

# Установка через mamba/conda
RUN mamba install -c conda-forge --quiet --yes ваш-пакет
```

После внесения изменений в [`Dockerfile`](Dockerfile), пересоберите образ:
```bash
docker compose build
docker compose up
```

## 🔗 Полезные ссылки

- [Официальная документация Jupyter Docker Stacks](https://jupyter-docker-stacks.readthedocs.io/en/latest/)
- [Документация Apache Spark](https://spark.apache.org/docs/latest/)
- [Руководство по Docker Compose](https://docs.docker.com/compose/)

## 💡 Советы для студентов

- Сохраняйте все ноутбуки **только в папке `work`** (она маппится на локальную папку `./notebooks`), так как только они сохраняются после остановки контейнера. Ноутбуки, созданные вне этой папки, будут утеряны.
- Используйте встроенный терминал Jupyter Lab для установки дополнительных пакетов без пересборки образа
- Для долгосрочных проектов рекомендуется кастомизировать [`Dockerfile`](Dockerfile) и сохранять изменения в репозитории
- Spark UI (http://localhost:6040/) поможет вам понять, как выполняются ваши Spark-задачи и оптимизировать их
