local db = GetDatabase()

db:Execute([[
    CREATE TABLE IF NOT EXISTS `players` (
        `steam_id` VARCHAR(255) NOT NULL,
        PRIMARY KEY (`steam_id`)
    );

    CREATE TABLE IF NOT EXISTS `characters` (
        `id` INT NOT NULL AUTO_INCREMENT,
        `steam_id` VARCHAR(255) NOT NULL,
        `name` VARCHAR(255) NOT NULL,
        `age` INT NOT NULL,
        `gender` VARCHAR(10) NOT NULL,
        PRIMARY KEY (`id`),
        FOREIGN KEY (`steam_id`) REFERENCES `players`(`steam_id`) ON DELETE CASCADE
    );

    CREATE TABLE IF NOT EXISTS `banned_players` (
        `steam_id` VARCHAR(255) NOT NULL,
        `ban_reason` TEXT NOT NULL,
        `ban_date` DATETIME NOT NULL,
        PRIMARY KEY (`steam_id`)
    );
]])
