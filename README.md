# Yolks

A curated collection of core images that can be used with Pelican's Egg system. Each image is rebuilt
periodically to ensure dependencies are always up-to-date.

Images are hosted on `ghcr.io` and exist under the `games`, `installers`, and `yolks` spaces. The following logic
is used when determining which space an image will live under:

* `games` — anything within the `games` folder in the repository. These are images built for running a specific game
or type of game.
* `installers` — anything living within the `installers` directory. These images are used by install scripts for different
Eggs within Pelican, not for actually running a game server. These images are only designed to reduce installation time
and network usage by pre-installing common installation dependencies such as `curl` and `wget`.
* `yolks` — these are more generic images that allow different types of games or scripts to run. They're generally just
a specific version of software and allow different Eggs within Pelican to switch out the underlying implementation. An
example of this would be something like Java or Python which are used for running bots, Minecraft servers, etc.

All of these images are available for `linux/amd64` and `linux/arm64` versions, unless otherwise specified, to use
these images on an arm system, no modification to them or the tag is needed, they should just work.

## Contributing

When adding a new version to an existing image, such as `java v42`, you'd add it within a child folder of `java`, so
`java/42/Dockerfile` for example. Please also update the correct `.github/workflows` file to ensure that this new version
is tagged correctly.

## Available Images

### [Oses](/oses)

* [alpine](/oses/alpine)
  * `ghcr.io/pelican-eggs/yolks:alpine`
* [debian](/oses/debian)
  * `ghcr.io/pelican-eggs/yolks:debian`
* [ubuntu](/oses/ubuntu)
  * `ghcr.io/pelican-eggs/yolks:ubuntu`

### [Apps](/apps)

* [`uptimekuma`](/apps/uptimekuma)
  * `ghcr.io/pelican-eggs/yolks:apps_uptimekuma`

### [Bot](/bot)

* [`bastion`](/bot/bastion)
  * `ghcr.io/pelican-eggs/yolks:bot_bastion`
* [`parkertron`](/bot/parkertron)
  * `ghcr.io/pelican-eggs/yolks:bot_parkertron`
* [`redbot`](/bot/red)
  * `ghcr.io/pelican-eggs/yolks:bot_red`
* [`sinusbot`](/bot/sinusbot)
  * `ghcr.io/pelican-eggs/yolks:bot_sinusbot`

### [Box64](/box64)

* [`Box64`](/box64)
  * `ghcr.io/pelican-eggs/yolks:box64`

### [Bun](/bun)

* [`Bun Canary`](/bun/canary)
  * `ghcr.io/pelican-eggs/yolks:bun_canary`
* [`Bun Latest`](/bun/latest)
  * `ghcr.io/pelican-eggs/yolks:bun_latest`

### [Cassandra](/cassandra)

* [`cassandra_java8_python27`](/cassandra/cassandra_java8_python2)
  * `ghcr.io/pelican-eggs/yolks:cassandra_java11_python2`
* [`cassandra_java11_python3`](/cassandra/cassandra_java11_python3)
  * `ghcr.io/pelican-eggs/yolks:cassandra_java11_python3`

### [Dart](/dart)

* [`dart2.17`](/dart/2.17)
  * `ghcr.io/pelican-eggs/yolks:dart_2.17`
* [`dart2.18`](/dart/2.18)
  * `ghcr.io/pelican-eggs/yolks:dart_2.18`
* [`dart2.19`](/dart/2.19)
  * `ghcr.io/pelican-eggs/yolks:dart_2.19`
* [`dart3.3`](/dart/3.3)
  * `ghcr.io/pelican-eggs/yolks:dart_3.3`
* [`dart stable`](/dart/stable)
  * `ghcr.io/pelican-eggs/yolks:dart_stable`

### [dotNet](/dotnet)

* [`dotnet2.1`](/dotnet)
  * `ghcr.io/pelican-eggs/yolks:dotnet_2.1`
* [`dotnet3.1`](/dotnet)
  * `ghcr.io/pelican-eggs/yolks:dotnet_3.1`
* [`dotnet5.0`](/dotnet)
  * `ghcr.io/pelican-eggs/yolks:dotnet_5`
* [`dotnet6.0`](/dotnet)
  * `ghcr.io/pelican-eggs/yolks:dotnet_6`
* [`dotnet7.0`](/dotnet)
  * `ghcr.io/pelican-eggs/yolks:dotnet_7`
* [`dotnet8.0`](/dotnet)
  * `ghcr.io/pelican-eggs/yolks:dotnet_8`
* [`dotnet9.0`](/dotnet)
  * `ghcr.io/pelican-eggs/yolks:dotnet_9`
* [`dotnet10.0`](/dotnet)
  * `ghcr.io/pelican-eggs/yolks:dotnet_10`
* [`dotnet11.0`](/dotnet)
  * `ghcr.io/pelican-eggs/yolks:dotnet_11`

### [Elixir](/elixir)

* [`elixir 1.14`](/elixir)
  * `ghcr.io/pelican-eggs/yolks:elixir_1.14`
* [`elixir 1.16`](/elixir)
  * `ghcr.io/pelican-eggs/yolks:elixir_1.16`
* [`elixir 1.17`](/elixir)
  * `ghcr.io/pelican-eggs/yolks:elixir_1.17`
* [`elixir 1.18`](/elixir)
  * `ghcr.io/pelican-eggs/yolks:elixir_1.18`
* [`elixir 1.19`](/elixir)
  * `ghcr.io/pelican-eggs/yolks:elixir_1.19`
* [`elixir 1.20`](/elixir)
  * `ghcr.io/pelican-eggs/yolks:elixir_1.20`
* [`elixir latest`](/elixir)
  * `ghcr.io/pelican-eggs/yolks:elixir_latest`

### [Erlang](/erlang)

* [`erlang22`](/erlang/22)
  * `ghcr.io/pelican-eggs/yolks:erlang_22`
* [`erlang23`](/erlang/23)
  * `ghcr.io/pelican-eggs/yolks:erlang_23`
* [`erlang24`](/erlang/24)
  * `ghcr.io/pelican-eggs/yolks:erlang_24`
* [`erlang25`](/erlang/25)
  * `ghcr.io/pelican-eggs/yolks:erlang_25`
* [`erlang26`](/erlang/26)
  * `ghcr.io/pelican-eggs/yolks:erlang_26`
* [`erlang27`](/erlang/27)
  * `ghcr.io/pelican-eggs/yolks:erlang_27`

### [Games](/games)

* [`altv`](/games/altv)
  * `ghcr.io/pelican-eggs/games:altv`
* [`arma3`](/games/arma3)
  * `ghcr.io/pelican-eggs/games:arma3`
* [`dayz`](/games/dayz)
  * `ghcr.io/pelican-eggs/games:dayz`
* [`hytale`](/games/hytale)
  * `ghcr.io/pelican-eggs/games:hytale`
* [`minetest`](/games/minetest)
  * `ghcr.io/pelican-eggs/games:minetest`  
* [`mohaa`](games/mohaa)
  * `ghcr.io/pelican-eggs/games:mohaa`  
* [`Multi Theft Auto: San Andreas`](games/mta)
  * `ghcr.io/pelican-eggs/games:mta` 
* [`Rust (dedicated server)`](games/rust)
  * `ghcr.io/pelican-eggs/games:rust`      
* [`samp`](/games/samp)
  * `ghcr.io/pelican-eggs/games:samp`  
* [`source`](/games/source)
  * `ghcr.io/pelican-eggs/games:source`
* [`thebattleforwesnoth`](/games/thebattleforwesnoth)
  * `ghcr.io/pelican-eggs/games:thebattleforwesnoth`
* [`valheim`](/games/valheim)
  * `ghcr.io/pelican-eggs/games:valheim`
* [`zandronum`](/games/zandronum)
  * `ghcr.io/pelican-eggs/games:zandronum`

### [Golang](/go)

* [`go1.14`](/go/1.14)
  * `ghcr.io/pelican-eggs/yolks:go_1.14`
* [`go1.15`](/go/1.15)
  * `ghcr.io/pelican-eggs/yolks:go_1.15`
* [`go1.16`](/go/1.16)
  * `ghcr.io/pelican-eggs/yolks:go_1.16`
* [`go1.17`](/go/1.17)
  * `ghcr.io/pelican-eggs/yolks:go_1.17`
* [`go1.18`](/go/1.18)
  * `ghcr.io/pelican-eggs/yolks:go_1.18`
* [`go1.19`](/go/1.19)
  * `ghcr.io/pelican-eggs/yolks:go_1.19`
* [`go1.20`](/go/1.20)
  * `ghcr.io/pelican-eggs/yolks:go_1.20`
* [`go1.21`](/go/1.21)
  * `ghcr.io/pelican-eggs/yolks:go_1.21`
* [`go1.22`](/go/1.22)
  * `ghcr.io/pelican-eggs/yolks:go_1.22`
* [`go1.23`](/go/1.23)
  * `ghcr.io/pelican-eggs/yolks:go_1.23`

### [Java](/java)

* [`java8`](/java/8)
  * `ghcr.io/pelican-eggs/yolks:java_8`
* [`java11`](/java/11)
  * `ghcr.io/pelican-eggs/yolks:java_11`
* [`java16`](/java/16)
  * `ghcr.io/pelican-eggs/yolks:java_16`
* [`java17`](/java/17)
  * `ghcr.io/pelican-eggs/yolks:java_17`
* [`java19`](/java/19)
  * `ghcr.io/pelican-eggs/yolks:java_19`
* [`java21`](/java/21)
  * `ghcr.io/pelican-eggs/yolks:java_21`
* [`java22`](/java/22)
  * `ghcr.io/pelican-eggs/yolks:java_22`
* [`java25`](/java/25)
  * `ghcr.io/pelican-eggs/yolks:java_25`
* [`java26`](/java/26)
  * `ghcr.io/pelican-eggs/yolks:java_26`
* [`java27`](/java/27)
  * `ghcr.io/pelican-eggs/yolks:java_27`

### [MariaDB](/mariadb)

* [`MariaDB 10`](/mariadb)
  * `ghcr.io/pelican-eggs/yolks:mariadb_10`
* [`MariaDB 11`](/mariadb)
  * `ghcr.io/pelican-eggs/yolks:mariadb_11`
* [`MariaDB 11.4`](/mariadb)
  * `ghcr.io/pelican-eggs/yolks:mariadb_11.4`
* [`MariaDB 12`](/mariadb)
  * `ghcr.io/pelican-eggs/yolks:mariadb_12`
* [`MariaDB 13`](/mariadb)
  * `ghcr.io/pelican-eggs/yolks:mariadb_13`
* [`MariaDB LTS`](/mariadb)
  * `ghcr.io/pelican-eggs/yolks:mariadb_lts`
* [`MariaDB Latest`](/mariadb)
  * `ghcr.io/pelican-eggs/yolks:mariadb_latest`

### [MongoDB](/mongodb)

* [`MongoDB 5`](/mongodb)
  * `ghcr.io/pelican-eggs/yolks:mongodb_5`
* [`MongoDB 6`](/mongodb)
  * `ghcr.io/pelican-eggs/yolks:mongodb_6`
* [`MongoDB 7`](/mongodb)
  * `ghcr.io/pelican-eggs/yolks:mongodb_7`
* [`MongoDB 8`](/mongodb)
  * `ghcr.io/pelican-eggs/yolks:mongodb_8`

### [Mono](/mono)

* [`mono_latest`](/mono/latest)
  * `ghcr.io/pelican-eggs/yolks:mono_latest`

### [Nodejs](/nodejs)

* [`node20`](/nodejs/20)
  * `ghcr.io/pelican-eggs/yolks:nodejs_20`
* [`node21`](/nodejs/21)
  * `ghcr.io/pelican-eggs/yolks:nodejs_21`
* [`node22`](/nodejs/22)
  * `ghcr.io/pelican-eggs/yolks:nodejs_22`  
* [`node23`](/nodejs/23)
  * `ghcr.io/pelican-eggs/yolks:nodejs_23`
* [`node24`](/nodejs/24)
  * `ghcr.io/pelican-eggs/yolks:nodejs_24` 
* [`node25`](/nodejs/25)
  * `ghcr.io/pelican-eggs/yolks:nodejs_25`
* [`node26`](/nodejs/26)
  * `ghcr.io/pelican-eggs/yolks:nodejs_26`
  
### [PostgreSQL](/postgres)

* [`Postgres 11`](/postgres)
  * `ghcr.io/pelican-eggs/yolks:postgres_11`
* [`Postgres 12`](/postgres)
  * `ghcr.io/pelican-eggs/yolks:postgres_12`
* [`Postgres 13`](/postgres)
  * `ghcr.io/pelican-eggs/yolks:postgres_13`
* [`Postgres 14`](/postgres)
  * `ghcr.io/pelican-eggs/yolks:postgres_14`
* [`Postgres 15`](/postgres)
  * `ghcr.io/pelican-eggs/yolks:postgres_15`
* [`Postgres 16`](/postgres)
  * `ghcr.io/pelican-eggs/yolks:postgres_16`
* [`Postgres 17`](/postgres)
  * `ghcr.io/pelican-eggs/yolks:postgres_17`
* [`Postgres 18`](/postgres)
  * `ghcr.io/pelican-eggs/yolks:postgres_18`

### [Python](/python)

* [`python3.7`](/python)
  * `ghcr.io/pelican-eggs/yolks:python_3.7`
* [`python3.8`](/python)
  * `ghcr.io/pelican-eggs/yolks:python_3.8`
* [`python3.9`](/python)
  * `ghcr.io/pelican-eggs/yolks:python_3.9`
* [`python3.10`](/python)
  * `ghcr.io/pelican-eggs/yolks:python_3.10`
* [`python3.11`](/python)
  * `ghcr.io/pelican-eggs/yolks:python_3.11`
* [`python3.12`](/python)
  * `ghcr.io/pelican-eggs/yolks:python_3.12`
* [`python3.13`](/python)
  * `ghcr.io/pelican-eggs/yolks:python_3.13`
* [`python3.14`](/python)
  * `ghcr.io/pelican-eggs/yolks:python_3.14`
* [`python3.15`](/python)
  * `ghcr.io/pelican-eggs/yolks:python_3.15`

### [Redis](/redis)

* [`Redis 6`](/redis)
  * `ghcr.io/pelican-eggs/yolks:redis_6`
* [`Redis 7`](/redis)
  * `ghcr.io/pelican-eggs/yolks:redis_7`
* [`Redis 8`](/redis)
  * `ghcr.io/pelican-eggs/yolks:redis_8`

### [Rust](/rust)

* ['rust1.56'](/rust/1.56)
  * `ghcr.io/pelican-eggs/yolks:rust_1.56`
* ['rust1.60'](/rust/1.60)
  * `ghcr.io/pelican-eggs/yolks:rust_1.60`
* ['rust latest'](/rust/latest)
  * `ghcr.io/pelican-eggs/yolks:rust_latest`

### [SteamCMD](/steamcmd)
* [`SteamCMD Debian latest`](/steamcmd/debian)
  * `ghcr.io/pelican-eggs/steamcmd:debian`
* [`SteamCMD Debian Dotnet`](/steamcmd/dotnet)
  * `ghcr.io/pelican-eggs/steamcmd:dotnet`
* [`SteamCMD Proton`](/steamcmd/proton)
  * `ghcr.io/pelican-eggs/steamcmd:proton`
* [`SteamCMD Proton 8`](/steamcmd/proton_8)
  * `ghcr.io/pelican-eggs/steamcmd:proton_8`
* [`SteamCMD Proton 10`](/steamcmd/proton_10)
  * `ghcr.io/pelican-eggs/steamcmd:proton_10`  
* [`SteamCMD Sniper latest`](/steamcmd/sniper)
  * `ghcr.io/pelican-eggs/steamcmd:sniper`
* [`SteamCMD Ubuntu latest LTS`](/steamcmd/ubuntu)
  * `ghcr.io/pelican-eggs/steamcmd:ubuntu`

### [Voice](/voice)
* [`Mumble`](/voice/mumble)
  * `ghcr.io/pelican-eggs/yolks:voice_mumble`
* [`TeaSpeak`](/voice/teaspeak)
  * `ghcr.io/pelican-eggs/yolks:voice_teaspeak`

### [Wine](/wine)

* [`Wine 7`](/wine/7)
  * `ghcr.io/pelican-eggs/yolks:wine_7`
* [`Wine 8`](/wine/8)
  * `ghcr.io/pelican-eggs/yolks:wine_8`
* [`Wine 9`](/wine/9)
  * `ghcr.io/pelican-eggs/yolks:wine_9`
* [`Wine 10`](/wine/10)
  * `ghcr.io/pelican-eggs/yolks:wine_10`
  * [`Wine 10`](/wine/11)
  * `ghcr.io/pelican-eggs/yolks:wine_11`
* [`Wine latest`](/wine/latest/)
  * `ghcr.io/pelican-eggs/yolks:wine_latest`
* [`Wine devel`](/wine/devel/)
  * `ghcr.io/pelican-eggs/yolks:wine_devel`
* [`Wine staging`](/wine/staging/)
  * `ghcr.io/pelican-eggs/yolks:wine_staging`

### [Installation Images](/installers)

* [`alpine-install`](/installers/alpine)
  * `ghcr.io/pelican-eggs/installers:alpine`
* [`debian-install`](/installers/debian)
  * `ghcr.io/pelican-eggs/installers:debian`
* [`ubuntu-install`](/installers/ubuntu)
  * `ghcr.io/pelican-eggs/installers:ubuntu`
* [`java8-install`](/installers/java_8)
  * `ghcr.io/pelican-eggs/installers:java_8`
* [`java11-install`](/installers/java_11)
  * `ghcr.io/pelican-eggs/installers:java_11`
* [`java17-install`](/installers/java_17)
  * `ghcr.io/pelican-eggs/installers:java_17`
* [`java21-install`](/installers/java_21)
  * `ghcr.io/pelican-eggs/installers:java_21`
* [`java25-install`](/installers/java_25)
  * `ghcr.io/pelican-eggs/installers:java_25`
