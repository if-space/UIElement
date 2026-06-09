using System;

namespace Lessons
{
    class Program
    {
        static void Main(string[] args)
        {
            int health = 4, maxHealth = 10;
            int mana = 5, maxMana = 10;

            DrawBar(health, maxHealth, 0, ConsoleColor.Green);
            DrawBar(mana, maxMana, 1, ConsoleColor.Yellow);
        }

        static void DrawBar(int value, int maxValue, int position, ConsoleColor color)
        {
            ConsoleColor defaultColor = Console.BackgroundColor;

            string bar = "";

            for (int i = 0; i < value; i++)
                bar = bar + "#";

            Console.SetCursorPosition(0, position);
            Console.Write("|");
            Console.BackgroundColor = color;
            Console.Write(bar);
            Console.BackgroundColor = defaultColor;

            bar = "";

            for (int i = value; i < maxValue; i++)
                bar = bar + "_";

            Console.Write(bar + "|");
        }
    }
}
