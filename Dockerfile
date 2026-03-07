#==> Start of layer: core
FROM ruby:3.3.1-alpine AS core

WORKDIR /rails
COPY . /rails

RUN apk add --no-cache \
  build-base \
  git \
  postgresql-dev \
  tzdata \
  libxml2-dev \
  libxslt-dev \
  dos2unix

COPY Gemfile Gemfile.lock ./
#==> End of layer: core

#==> Start of layer: gems
FROM core AS gems

RUN gem install bundler \
  && bundle config set --local jobs 4 \
  && bundle install
#==> End of layer: gems

#==> Start of layer: entrypoint
COPY docker-entrypoint.sh /usr/bin/
RUN chmod +x /usr/bin/docker-entrypoint.sh

ENTRYPOINT ["docker-entrypoint.sh"]
#==> End of layer: entrypoint
