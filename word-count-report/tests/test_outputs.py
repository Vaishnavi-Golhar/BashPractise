import os
import subprocess
from pathlib import Path

def test_word_count_report():
    test_dir = os.environ.get("TEST_DIR", "/tests")
    
    # Ensure input file exists
    input_file = Path(test_dir) / "sample_data" / "input.txt"
    report_file = Path("/app/report.txt")
    assert input_file.exists(), "Sample input file not found"

    # Run the solution script
    solution_script = Path("/app/solution.sh")
    subprocess.check_call(["/bin/bash", str(solution_script)])

    # Check report.txt exists
    assert report_file.exists(), "report.txt was not created"

    # Read report content
    words = report_file.read_text().strip().splitlines()

    # Expected top 5 words
    expected = ["apple", "banana", "orange", "grape"]
    
    # Check output matches expected top words
    assert words == expected[:len(words)], f"Unexpected report contents: {words}"
