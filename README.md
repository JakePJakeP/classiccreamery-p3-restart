[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/Hzhmy0hs)
[![Open in Visual Studio Code](https://classroom.github.com/assets/open-in-vscode-2e0aaae1b6195c2367325f4f02e2d04e9abb55f0b24a779b69b11b9e10269abc.svg)](https://classroom.github.com/online_ide?assignment_repo_id=22978695&assignment_repo_type=AssignmentRepo)
# 67-272: ClassicCreamery Project - Phase 3

We will continue our project to develop a foundation for the ClassicCreamery management system in this phase. We will focus our efforts on building out the models for the three entities given to you in the this phase's ERD in `docs/creamery_erd_full.pdf` and adding all necessary business logic. In addition, you will have to write unit tests for all models and ensure that test coverage is complete.

We will also be doing some simple API building in this phase and introduce you to authentication and authorization.

**Grading**

This phase will constitute 10 percent of your final course grade and is broken down into the following three components:

1. **Creation of Models**: Models for the entities listed in the ERD found in this project's `docs` directory need to be created. Also, in the `docs` directory, you are given a spec sheet on essential methods each model must have; those methods must be fully implemented. In addition, there are modifications to both the `Employee` and `Assignment` models that will require database migrations; _these migration must add new fields to their tables,_ not re-create the tables. The project must be **using Rails 8.1.1 and Ruby 3.4.7**

2. **Unit Testing**: Unit tests for all methods in all models must be written and fully passing. We will check to ensure there is 100 percent code coverage for unit tests using the `simplecov` gem used in class and lab. Because `simplecov` suffers from some false positives (as mentioned in class), we may spot-check tests to ensure specific tests were included. Because we have service objects that are tested as well as models, the best measure of coverage will come by running `rails test`, testing the models and the services. There are steep penalties for less than 100 percent coverage and no credit at all for less than 90 percent coverage.

3. **Additional Testing**: To expose you to authorization and to service objects, we are giving you the following testing challenges:

- For authorization, we've given you a working context and a set of tests that describe the authorizations of each role. Read through these materials and build an `app/models/ability.rb` file that will pass these test.
- For services, we have given you `DateRange` service object that is fully written and tested. We have given you the tests for `TimeClock` service and you will need to provide the code to pass these tests. Finally, we have given you a working `PayrollCalculator` (as well as a `Payroll` model that is tested) and you are required to write the tests for this service so that it is at full test coverage. _Note that simplecov will miss certain cases that you must identify on your own._

  Note that for the additional testing, in some cases we've given you both the class and the tests (`DateRange`, `Payroll`), in some cases we've given you the class, and requiring the tests (`PayrollCalculator`) and in some cases we've given you tests and required the model code that will pass the tests (`Ability`, `TimeClock`). On the exam, we are likely to do a similar exercise so it would probably be a good idea to practice these without resorting to generative AI tools until the end as a double-check.

**Checkpoint**

On **March 11th**, the `PayGrade` models must be created and tested. Furthermore, a new migration adding the `username` and `password_digest` fields to `Employee` must be created as well as a new migration to add a connection to `PayGrade`. In addition, any new requirements for prior models (`Employee`, `Store`, and `Assignment`) must be completed and working.

All checkpoints are due in your GitHub repository before 11:59pm EST on the date specified. We are not explicitly checking for test coverage on checkpoints, only that the specified tests exist and they pass. Checkpoints will be submitted via GitHub and Gradescope (additional instructions to follow).

**Other Notes**

1. Note that in the models we've given you, we use a series of helpers that allow us to not have to copy-paste certain methods, such as `make_inactive` and `is_active_in_system`, and keep our code cleaner. You are welcome to use these helpers yourself (and cut back on copy-paste) and can see the code for this in `lib/helpers` if you want to study it more for yourself. You are also free to continue copy-pasting code if you prefer and are comfortable with the risk of error that comes with copy-paste.

2. This phase we are giving you the testing context we've used to build out the solution. It will not fully work until all the models are in place and (at minimum) relationships created. You are not required to use the context we give you, but it is recommended that you use it. A warning on one potential gotcha: both the factories and context for `Employee` and `Assignment` will need to be updated once you complete the database migrations and add the new fields to those models. (The tests would pass now, but not once you add the new fields.)

3. We strongly advise you _NOT_ to use `rails generate scaffold ...` but rather `rails generate model ...` in creating your models for this phase. Scaffolding will generate lots of extra code that may inadvertently impact your test coverage and cause you to lose points. We will have no sympathy if you ignore this warning and lose points.

4. If we have installed a gem in the `Gemfile`, then use the version we've specified. However, be aware that there are gems that we've demo'ed in class that you will have to install yourself for this phase.

5. Doing the checkpoint will keep you from getting too far behind, **but _only_ doing the minimum will pretty much ensure a miserable final week.** Our advice is to follow the path but work ahead of the minimum requirements.

**Turning in Phase 3**

Your project should be turned in via your private repository on GitHub **before 11:59 pm (EST) on Sunday, March 22nd, 2026**. Once it's in your repo, you will then submit it from there to Gradescope. More instructions on submitting to the autograder will be posted separately. The solution for this phase (i.e., starter code for the next phase) will be released soon after; no late assignments will be accepted after solutions are released.

Again, if you have questions regarding the turn-in of this project or problems downloading any of the materials below, please post them on Piazza or ask someone well in advance of the turn-in date. Waiting until the day before it is due to get help is unwise -- you risk not getting a timely response that close to the deadline and will not be given an extension because of such an error.
