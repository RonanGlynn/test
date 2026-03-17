ulysses_quiz <- function() {
  questions <- list(
    list(
      q = "In what year is Ulysses set?",
      a = c("1904", "1914", "1922", "1900"),
      correct = 1
    ),
    list(
      q = "On what date does the action of Ulysses take place?",
      a = c("June 16, 1904", "July 4, 1904", "June 16, 1922", "March 16, 1904"),
      correct = 1
    ),
    list(
      q = "What is the name of the protagonist of Ulysses?",
      a = c("Leopold Bloom", "Stephen Dedalus", "Buck Mulligan", "Blazes Boylan"),
      correct = 1
    ),
    list(
      q = "What is Leopold Bloom's occupation?",
      a = c("Newspaper advertisement canvasser", "Doctor", "Teacher", "Lawyer"),
      correct = 1
    ),
    list(
      q = "What is the name of Bloom's wife?",
      a = c("Molly", "Nora", "Milly", "Gerty"),
      correct = 1
    ),
    list(
      q = "What is Stephen Dedalus's relationship to Leopold Bloom?",
      a = c("No prior relationship; they meet during the day", "Bloom is Stephen's uncle", "Stephen is Bloom's employee", "They are neighbours"),
      correct = 1
    ),
    list(
      q = "Which Homer epic does Ulysses parallel?",
      a = c("The Odyssey", "The Iliad", "The Aeneid", "Works and Days"),
      correct = 1
    ),
    list(
      q = "What is the name of Bloom's deceased infant son?",
      a = c("Rudy", "Georgie", "Simon", "Henry"),
      correct = 1
    ),
    list(
      q = "In which city does Ulysses take place?",
      a = c("Dublin", "London", "Cork", "Belfast"),
      correct = 1
    ),
    list(
      q = "Who is Molly Bloom's lover during the novel?",
      a = c("Blazes Boylan", "Buck Mulligan", "Simon Dedalus", "The Citizen"),
      correct = 1
    ),
    list(
      q = "What is the name of the episode set in a maternity hospital?",
      a = c("Oxen of the Sun", "Circe", "Nausicaa", "Cyclops"),
      correct = 1
    ),
    list(
      q = "Which episode takes the form of a play script with hallucinations?",
      a = c("Circe", "Oxen of the Sun", "Ithaca", "Penelope"),
      correct = 1
    ),
    list(
      q = "What technique is used in the final Penelope episode (Molly's monologue)?",
      a = c("Stream of consciousness with almost no punctuation", "Third-person omniscient narration", "Epistolary form", "Dramatic dialogue"),
      correct = 1
    ),
    list(
      q = "What is Buck Mulligan's first name?",
      a = c("Malachi", "Michael", "Maurice", "Martin"),
      correct = 1
    ),
    list(
      q = "Where does the novel open (the Telemachus episode)?",
      a = c("The Martello tower at Sandycove", "Bloom's house on Eccles Street", "Davy Byrne's pub", "The National Library"),
      correct = 1
    ),
    list(
      q = "What does Leopold Bloom eat for breakfast at the start of his day?",
      a = c("Grilled mutton kidneys", "Bread and butter", "Porridge", "Smoked salmon"),
      correct = 1
    ),
    list(
      q = "In the Aeolus episode, where do the characters gather?",
      a = c("A newspaper office", "A hospital", "A library", "A pub"),
      correct = 1
    ),
    list(
      q = "What pseudonym does Bloom use when corresponding with Martha Clifford?",
      a = c("Henry Flower", "James Duffy", "Paul de Kock", "Hugh Boylan"),
      correct = 1
    ),
    list(
      q = "Who wrote Ulysses?",
      a = c("James Joyce", "Samuel Beckett", "W.B. Yeats", "Oscar Wilde"),
      correct = 1
    ),
    list(
      q = "In what year was Ulysses first published in book form?",
      a = c("1922", "1904", "1916", "1930"),
      correct = 1
    )
  )

  cat("Welcome to the Ulysses Quiz!\n")
  cat("Answer 20 questions about James Joyce's Ulysses.\n")
  cat("Enter the number of your answer (1-4) for each question.\n\n")

  score <- 0

  for (i in seq_along(questions)) {
    q <- questions[[i]]
    cat(sprintf("Question %d: %s\n", i, q$q))
    for (j in seq_along(q$a)) {
      cat(sprintf("  %d. %s\n", j, q$a[[j]]))
    }

    repeat {
      answer_raw <- readline(prompt = "Your answer: ")
      answer <- suppressWarnings(as.integer(answer_raw))
      if (!is.na(answer) && answer >= 1 && answer <= 4) break
      cat("Please enter a number between 1 and 4.\n")
    }

    if (answer == q$correct) {
      cat("Correct!\n\n")
      score <- score + 1
    } else {
      cat(sprintf("Wrong. The correct answer was: %s\n\n", q$a[[q$correct]]))
    }
  }

  cat("=============================\n")
  cat(sprintf("Quiz complete! Your score: %d / 20\n", score))
  pct <- round(score / 20 * 100)
  cat(sprintf("That's %d%%.\n", pct))

  if (pct == 100) {
    cat("Perfect score! You know Ulysses inside out.\n")
  } else if (pct >= 80) {
    cat("Excellent work!\n")
  } else if (pct >= 60) {
    cat("Good effort!\n")
  } else if (pct >= 40) {
    cat("Keep reading!\n")
  } else {
    cat("Time to revisit Joyce's masterpiece.\n")
  }

  invisible(score)
}

ulysses_quiz()
