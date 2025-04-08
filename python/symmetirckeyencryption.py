from cryptography.fernet import Fernet

message="Hi How Are you"

key=Fernet.generate_key()

encrypted_content = Fernet(key).encrypt(message.encode())

print("original content:",message)
print("encrypted_content:",encrypted_content)
decrypted_content=Fernet(key).decrypt(encrypted_content)
print("decrypted_content:",decrypted_content)