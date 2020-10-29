package com.dteam.pigeon

import org.springframework.boot.SpringApplication
import org.springframework.boot.autoconfigure.SpringBootApplication
import org.springframework.data.jpa.repository.config.EnableJpaRepositories

@SpringBootApplication
@EnableJpaRepositories
open class PigeonApplication

    fun main(args: Array<String>) {
        SpringApplication.run(PigeonApplication::class.java, *args)
    }