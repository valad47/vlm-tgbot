return {
       pkgname = "tgbot",
       luau_files = {
           "src/tgbot.luau",
       },
       dependency = {
           "network",
           "io",
           "json",
           "task",
           "color",
           "signal"
       }
}
