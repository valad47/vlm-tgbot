return {
       pkgname = "tgbot",
       luau_files = {
           "src/tgbot.luau",
           "src/tgbot_types.luau",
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
