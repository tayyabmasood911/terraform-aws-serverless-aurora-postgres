import os
import unittest


class TestComponentIntegrity(unittest.TestCase):
    def test_readme_exists(self):
        self.assertTrue(os.path.exists("README.md"), "README.md must be present")

    def test_makefile_exists(self):
        self.assertTrue(os.path.exists("Makefile"), "Makefile must be present")

    def test_ci_workflow_exists(self):
        self.assertTrue(os.path.exists(".github/workflows/ci.yml"), "CI workflow must be present")

    def test_backend_example_exists(self):
        self.assertTrue(os.path.exists("backend.tf.example"), "backend.tf.example must be present")

    def test_complete_example_exists(self):
        for name in ["main.tf", "variables.tf", "outputs.tf", "README.md"]:
            path = os.path.join("examples", "complete", name)
            self.assertTrue(os.path.exists(path), f"{path} must be present")

    def test_environment_template_exists(self):
        self.assertTrue(os.path.exists("config/production.env.example"), "Env template must be present")


if __name__ == "__main__":
    unittest.main()
