FROM=$1
TO=$2

if [ "${FROM}" = "${TO}" ]; then
    echo "Nothing to replace, the value is already set to ${TO}."
    exit 0
fi

echo "Replacing all statically built instances of $FROM with $TO."

for file in $(egrep -r -l "${FROM}" apps/web/.next/ apps/web/public/); do
    echo "Processing $file..."
    sed "s|${FROM}|${TO}|g" "$file" > "$file.tmp" && mv "$file.tmp" "$file" || {
        echo "Failed to replace $file, trying alternative method..."
        sed "s|${FROM}|${TO}|g" "$file" > "/tmp/sed_temp" && cat "/tmp/sed_temp" > "$file" && rm "/tmp/sed_temp"
    }
done
