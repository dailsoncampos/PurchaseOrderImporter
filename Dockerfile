FROM ruby:3.2.2

RUN apt-get update -qq && apt-get install -y nodejs postgresql-client && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

RUN useradd -m -u 1000 appuser

COPY Gemfile* ./

RUN gem install bundler && bundle install

COPY . .

RUN chown -R appuser:appuser /workspace

COPY entrypoint.sh /workspace/entrypoint.sh

RUN chmod +x /workspace/entrypoint.sh

USER appuser

ENTRYPOINT ["./entrypoint.sh"]

EXPOSE 3000

CMD ["rails", "server", "-b", "0.0.0.0"]
