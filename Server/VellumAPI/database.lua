local db = GetDatabase()

function Vellum.Database.GetDBHandle()
    return db
end


db:Execute([[
    CREATE TABLE IF NOT EXISTS `players` (
        `steam_id` VARCHAR(255) NOT NULL,
        `is_banned` BOOLEAN NOT NULL DEFAULT FALSE,
        `is_admin` BOOLEAN NOT NULL DEFAULT FALSE,
        PRIMARY KEY (`steam_id`)
    );

    CREATE TABLE IF NOT EXISTS `characters` (
        `char_id` INT NOT NULL AUTO_INCREMENT,
        `steam_id` VARCHAR(255) NOT NULL,
        `hwid` VARCHAR(255) NOT NULL,
        `first_name` VARCHAR(24) NOT NULL,
        `last_name` VARCHAR(24) NOT NULL,
        `age` INT NOT NULL,
        `gender` VARCHAR(10) NOT NULL,
        `money` int NOT NULL DEFAULT 0,
        `inventory` LONGTEXT NOT NULL DEFAULT "{}",
        `last_pos` LONGTEXT NOT NULL DEFAULT "{}",
        `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
        `updated_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3),
        PRIMARY KEY (`char_id`),
        FOREIGN KEY (`steam_id`) REFERENCES `players`(`steam_id`) ON DELETE CASCADE
    );
]])
