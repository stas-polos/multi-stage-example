FROM python:3.7-slim AS builder

RUN pip wheel --no-cache-dir --no-deps \
    -w /build/wheels \
    networkx \
    dash \
    plotly \
    ;

FROM python:3.7-slim AS production

WORKDIR /app

RUN groupadd -r webservice && useradd --no-log-init -r -g webservice webservice

COPY --from=builder /build/wheels /tmp/wheels
RUN pip install --no-cache-dir /tmp/wheels/*.whl \
    && rm -rf /tmp/wheels \
    ;

COPY . .

EXPOSE 8050
CMD ["python", "GraphAnalysis.py", "obj_dependency_data_cmd_combination.csv"]
