import pyautogui
import time

interval_seconds = 4

try:
    while True:
        pyautogui.press("shift")
        print(f"Shift pressed at {time.ctime()}")
        time.sleep(interval_seconds)
except KeyboardInterrupt:
    print("Script stopped.")
