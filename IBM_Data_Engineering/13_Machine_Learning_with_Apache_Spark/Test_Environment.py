import sys

def test_environment():
    print("=" * 50)
    print("Testing Jupyter Notebook Environment Setup")
    print("=" * 50)
    
    # 1. Check Python Version
    print(f"[1/5] Python Version: {sys.version.split()[0]}")
    
    # 2. Check findspark and initialize
    try:
        import findspark
        findspark.init()
        print("[2/5] SUCCESS: findspark imported and initialized successfully.")
    except ImportError:
        print("[2/5] ERROR: findspark is not installed. Run `!pip install findspark -q`.")
        return
    except Exception as e:
        print(f"[2/5] WARNING: findspark init warning: {e}")

    # 3. Check PySpark Installation & Imports
    try:
        import pyspark
        from pyspark.sql import SparkSession
        from pyspark.ml import Pipeline
        from pyspark.ml.feature import VectorAssembler, StandardScaler, StringIndexer
        from pyspark.ml.regression import LinearRegression
        from pyspark.ml.evaluation import RegressionEvaluator
        print(f"[3/5] SUCCESS: PySpark (v{pyspark.__version__}) and ML modules imported successfully.")
    except ImportError as e:
        print(f"[3/5] ERROR: Missing PySpark library or submodule: {e}")
        print("      Run `!pip install pyspark==3.1.2 -q` to fix.")
        return

    # 4. Test SparkSession Creation
    try:
        spark = SparkSession.builder \
            .appName("EnvTestSession") \
            .master("local[*]") \
            .getOrCreate()
        print("[4/5] SUCCESS: SparkSession created successfully.")
    except Exception as e:
        print(f"[4/5] ERROR: Failed to create SparkSession: {e}")
        return

    # 5. Test Basic Spark Functionality & Data Operations
    try:
        data = [("Frequency", 800.0), ("SoundLevel", 126.2)]
        df = spark.createDataFrame(data, ["Metric", "Value"])
        count = df.count()
        if count == 2:
            print("[5/5] SUCCESS: Spark DataFrame operations are functioning properly.")
        else:
            print("[5/5] WARNING: DataFrame count check failed.")
    except Exception as e:
        print(f"[5/5] ERROR: Spark DataFrame test failed: {e}")
    finally:
        spark.stop()
        print("=" * 50)
        print("Environment setup test complete!")
        print("=" * 50)

if __name__ == "__main__":
    test_environment()