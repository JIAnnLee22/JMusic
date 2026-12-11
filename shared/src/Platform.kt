package jiannlee22.music

interface Platform {
    val name: String
}

expect fun getPlatform(): Platform
