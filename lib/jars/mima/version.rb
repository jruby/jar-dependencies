# frozen_string_literal: true

module Jars
  module Mima
    MIMA_VERSION = '3.0.5'
    SLF4J_VERSION = '2.0.20'

    MAVEN_CENTRAL = 'https://repo.maven.apache.org/maven2'
    MIMA_DIR = 'lib/jars/mima'

    # GAV and SHA-1 checksum (as published on Maven Central) for each jar
    jars = %w[
      org.slf4j:slf4j-api:2.0.20
      7fea9d92ba67e9b3c8f03515fb202b86a1fe44f6

      org.slf4j:slf4j-simple:2.0.20
      b08c9c3983e9fa3b37b929251523ae74ab7b680a

      eu.maveniverse.maven.mima:context:3.0.5
      1a9d5afe1b3fc0ec7cf0c706e76c50770ee5d44e

      eu.maveniverse.maven.mima.runtime:standalone-static-uber:3.0.5
      21db9b881a7a39213923faf01497ea68a1e1d627
    ]

    JARS = jars.each_slice(2).to_h do |gav, sha1|
      group, artifact, version = gav.split(':')
      group = group.tr('.', '/')
      jar_file = "#{artifact}-#{version}.jar"
      [
        jar_file,
        {
          url: "#{MAVEN_CENTRAL}/#{group}/#{artifact}/#{version}/#{jar_file}",
          sha1: sha1
        }
      ]
    end
  end
end
