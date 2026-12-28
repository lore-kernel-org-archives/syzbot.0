Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479211;
	b=4FMkV6nfgyVxUhqfDdG9j8bCxLK8g2EKNOTizGTY6g3DtjmqZBh28RrvaTVp/VhCRDvD
	 vH7J8zciYRU6yEH/y7SK11PI6KcRIdnSbDAFMM4//LNiE3lMdglfet2B5F5MFbR9koWpk
	 3I8hEEuyWnZf+ZcQMx1I0b0oRbqXYrfGxpqopKrxEaRRz9JEyu3i1WSv1d23EFNpUYNfV
	 UdJ0YC3nWozqzR6AVY0AOZ2VlkJbivOHRZM9Knx2aiSILWSZUBXAY+oMimChB7T4bKl+J
	 OB38/91zd8sS8SZyXoYUuQJoVwoEuUQYQJZJ6UcGEB8wgh+cOBTqptZ/EcMIs2OcUAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=q1fOmiL78r0UD0MOAO/4lFdtQ1QxDY8RXDBe6cb0CLE=;
	b=HXYiHR8qL525Z9251e5jX5Lo0BeXQ+bGqp7c99dRclpf+b7gUiDqoRwUFNDzwS3RpFAk
	 5vi6R28FWmA7o0OZRfG3++QgM/Hsq5sPLpOYFxYBjxI2BDJwTsndbAemNA1eiaNwPeOJx
	 XFHCgyJeGYHWQ5nkFPyAq6U/oYK/6iI3beEeZjTS8Ez0eRw8vHMAN01VlEmOCpM/fruXD
	 9kl/mGCKznvtDvDWgt5nsq2q4W60GIpRCPyVnFJU0VDQPJwZbsDkYhukN4CwiPZAdHTR8
	 /+QouRS1wg7+JBnE6jL3APrcwzmLkObK2ZicRTYKjy7aJNgBfpMhKYphf6yEdpv8hVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Poscc0bC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C460E606A686
	for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 17:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Poscc0bC
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 933331F000D9;
	Mon, 28 Dec 2026 17:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798479211;
	bh=q1fOmiL78r0UD0MOAO/4lFdtQ1QxDY8RXDBe6cb0CLE=;
	h=From:To:Cc:Subject:Date;
	b=Poscc0bCnLmUdcUNgufzHHJG57RY5IVCnY49znlTsquEd7eP+qYCoHNlmLO3xsFDu
	 i9jWZYQj5UxeIahywwHm52ciGsue1gJH1x6aUFpcKguvtHhkgQkJgHGoA5O/dUC4ul
	 HThbCwbzjEgAfck2sVISoM6zYFdW8sjnLUPcJzbiNrpesSYpkjNrRUCK6lKP8Ff3+V
	 9hxGtpqH2e7zZDtVcuK/ph8tEUzxZZ1VHZskc95snfvXUvTa9AGjMsYW0QCX9oAev4
	 WjxkdOsUWmR7QgIgwzw15wjQeejYWJDiUhYLOchXpo6vDJWOsFGFm9c12hc820jmVE
	 M1vHHJx3QanOQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] dm thin metadata: zero-initialize dm_pool_metadata on allocation
Message-ID: <88f40db6-741f-433c-8e32-8c866718d777@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Mon, 28 Dec 2026 17:33:31 +0000 (UTC)

dm_pool_metadata_open() allocates struct dm_pool_metadata with
kmalloc_obj(*pmd) and does not initialize its embedded data_space_map_root
and metadata_space_map_root staging buffers (each SPACE_MAP_ROOT_SIZE, or
128 bytes). save_sm_roots() populates these buffers using dm_sm_root_size()
and dm_sm_copy_root(), which for both space map implementations only write
sizeof(struct disk_sm_root) (32 bytes), leaving the trailing 96 bytes of
each buffer uninitialized. copy_sm_roots() then copies the full 128 bytes
of both buffers into struct thin_disk_superblock in both
__write_initial_superblock() and __commit_transaction(), leaking 192 bytes
of uninitialized slab memory to block 0 of the metadata device. When sector
0 is later read back during partition scanning, valid_ptec_sector()
checksums those bytes and triggers a KMSAN uninit-value report in
adfspart_check_POWERTEC().

Use kzalloc_obj(*pmd) instead of kmalloc_obj(*pmd) in
dm_pool_metadata_open() so struct dm_pool_metadata and the unused trailing
bytes of both space map root buffers are zero-initialized on allocation.
This prevents uninitialized kernel memory from being written to the
metadata device and matches dm-cache-metadata.c, dm-clone-metadata.c, and
dm-era-target.c, which already zero-allocate their metadata structs with
kzalloc_obj().

Fixes: 5a32083d03fb ("dm: take care to copy the space map roots before
locking the superblock")
Cc: stable@vger.kernel.org

Fixes: 5a32083d03fb ("dm: take care to copy the space map roots before locking the superblock")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+edd08eeaddccb89712ee@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=edd08eeaddccb89712ee
Link: https://syzkaller.appspot.com/ai_job?id=c8a98a1f-fe75-49a3-84a6-540a28093a97
To: "Alasdair Kergon" <agk@redhat.com>
To: "Benjamin Marzinski" <bmarzins@redhat.com>
To: <dm-devel@lists.linux.dev>
To: "Mikulas Patocka" <mpatocka@redhat.com>
To: "Mike Snitzer" <snitzer@kernel.org>
To: "Joe Thornber" <ejt@redhat.com>

---
diff --git a/drivers/md/dm-thin-metadata.c b/drivers/md/dm-thin-metadata.c
index 03df0b1aa..2bd8b3d03 100644
--- a/drivers/md/dm-thin-metadata.c
+++ b/drivers/md/dm-thin-metadata.c
@@ -961,7 +961,7 @@ struct dm_pool_metadata *dm_pool_metadata_open(struct block_device *bdev,
 	int r;
 	struct dm_pool_metadata *pmd;
 
-	pmd = kmalloc_obj(*pmd);
+	pmd = kzalloc_obj(*pmd);
 	if (!pmd) {
 		DMERR("could not allocate metadata struct");
 		return ERR_PTR(-ENOMEM);


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).
Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
