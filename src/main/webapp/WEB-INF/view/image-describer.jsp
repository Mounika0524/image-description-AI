<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>AI Image Description</title>

<script src="https://cdn.tailwindcss.com"></script>

<style>
.loader {
    border: 4px solid #ddd;
    border-top: 4px solid #2563eb;
    border-radius: 50%;
    width: 30px;
    height: 30px;
    animation: spin 0.7s linear infinite;
    margin: auto;
}

@keyframes spin {
    100% { transform: rotate(360deg); }
}
</style>
</head>

<body class="bg-gray-100">

<div class="max-w-4xl mx-auto py-10">

    <h1 class="text-4xl text-center font-bold text-blue-600 mb-10">
        AI Image Description
    </h1>

    <div class="bg-white shadow-lg rounded-xl p-8">

        <!-- Upload Form -->
        <h2 class="text-xl mb-2 font-semibold">Upload Image (JPG / PNG)</h2>

        <form action="/describe" method="post" enctype="multipart/form-data">
            <input type="file" id="imageInput" name="image"
                   class="border p-2 rounded-lg w-full mb-4" required />

            <button type="submit"
                    class="bg-blue-600 text-white px-5 py-2 rounded-lg">
                Describe Image
            </button>
        </form>

        <!-- Loader -->
        <div id="loader" class="loader hidden mt-4"></div>

        <!-- Description Output -->
        <h2 class="text-xl font-semibold mt-8">Description</h2>

        <div id="output"
             class="bg-gray-50 border p-4 rounded-lg mt-2 whitespace-pre-wrap text-gray-700">
            ${description}
        </div>

    </div>
</div>

</body>
</html>
