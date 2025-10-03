import random
from byllm.llm import Model

# Initialize the LLM model (adjust model_name as needed)
glob llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False);

# AI hint function to provide smart hints
def give_hint(guess: int, correct_number: int) -> str by llm():
    prompt = f"The player guessed {guess}, the correct number is {correct_number}. Provide a fun, helpful hint."
    return llm.generate(prompt)

walker GuessGame {
    has guess: int;

    can start with `root entry;
    can process_guess with turn entry;
}

node turn {
    has correct_number: int = random.randint(1, 10);
}

with entry:__main__ {
    root spawn GuessGame(3);
    root spawn GuessGame(4);
    root spawn GuessGame(5);
    root spawn GuessGame(6);
}
