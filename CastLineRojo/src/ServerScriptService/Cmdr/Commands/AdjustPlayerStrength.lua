return {
    Name = "adjustPlayerStrength";
    Aliases  = {"aPS"};
    Description = "Set the player's fishing Power with their current rod equipped.";
    Group = "Admin";
    Args = {
        {
            Type = "player";
            Name = "Player";
            Description = "The player";
            -- Optional = true;
        },
        {
            Type = "number";
            Name = "Power";
            Description = "The new fishing Power";
            -- Optional = true;
        }
    }
}
