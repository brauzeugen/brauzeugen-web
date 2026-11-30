FROM ruby:4.0.10-alpine
MAINTAINER Josua Schmid <jschmid@fastmail.net>

RUN apk upgrade && apk add \
  build-base \
  libxml2-dev \
  libxslt-dev \
  postgresql-dev \
  tzdata \
  netcat-openbsd

ENV RAILS_ENV production

WORKDIR /usr/src/app
COPY .ruby-version Gemfile Gemfile.lock ./

RUN bundle config set --global frozen true \
  && bundle config set --global without "development test" \
  && bundle install

COPY . .
RUN bundle exec bin/rails assets:precompile

CMD ["/bin/sh", "bin/docker_start"]

