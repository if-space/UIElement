using System;

namespace Lessons
{
    class Program
    {
        static void Main(string[] args)
        {
            int health = 3;
            int maxHealt = 10;
            int maxPercent = 100;
            int healthInPercent = (health * maxPercent) / maxHealt;
            int healthPosition = 0;

            int mana = 5;
            int maxMana = 10;
            int manaInPercent = (mana * maxPercent) / maxMana;
            int manaPosition = 1;

            DrawBar(healthInPercent, maxHealt, healthPosition, ConsoleColor.Green);
            DrawBar(manaInPercent, maxMana, manaPosition, ConsoleColor.Red);
        }

        static void DrawBar(int percent, int barLength, int position, ConsoleColor color)
        {
            ConsoleColor defaultColor = Console.BackgroundColor;

            int filledInLife = (percent * barLength) / 100;
            int emptyLine = barLength - filledInLife;

            Console.SetCursorPosition(0, position);
            Console.Write("|");

            Console.BackgroundColor = color;
            string filledBar = GetString('#', filledInLife);
            Console.Write(filledBar);
            
            Console.BackgroundColor = defaultColor;

            string emptyBar = GetString('_', emptyLine);
            Console.Write(emptyBar + "|");
        }

        static string GetString(char symbol, int count)
        {
            string result = "";

            for (int i = 0; i < count; i++)
            {
                result = result + symbol;
            }

            return result;
        }
    }
}
