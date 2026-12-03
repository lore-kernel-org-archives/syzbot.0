Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300399;
	b=RrIHOYTqG2xH0fGNqtPHDuzvIS61Dk02BWOQZLfoWU5JCzhVKP4k9vX27iOFCeXprlQL
	 Ad3D0Jj0HsfEDlHzKwU0jy+VrhvK9pVUAjq775P2onk5suCgxq8oCPSpvZWZ+rPuhoYUZ
	 eM1LgRX27m13xVMhQU7FclUzVS7AStcitln964Qzx1wdKLAYmvpx+0Xv3jWmc/9z9R2Ml
	 NhmuzdEszRbPuYp5Gfhh1PGDsjbcZ7QWzyNbTaNcgVXvLGA3h0CJ9a8Y0927RBF8ec3GM
	 zv0B1dmQwzeljTPOenYVMankyhJ/DLWuUeoB+XYzT1PHFaJz9ms8pbWpLEyEFJxE2dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=RK9nGcfgnYKDEqvc1cegffb19USKUM6AchCzENK6AqE=;
	b=2VKWON0lXRLBh1nNbnestZwzis3wwuNtWbgWaMBUXH3BCc4BIgbBKcg/ErxkaglBakME
	 YLJYA3g5q5y7oOOcJOg8EbK6ZDZG1LPMRJUWsQmvyYnRxL+jtVRlmaOJcZSptpEhUdoIK
	 l7U4h6LiK2mX+8S6v2tGKMxWtW66SYGgOaYJaytKccSOjLwmi91XhJGBuasttB4iP//MC
	 eFfaqSp0SxvGKMsK6Gmotst6gEd3vkX3IROWugZM5ID0iqMP/UbjQIij3KCvXr9SyfXDV
	 JnZdyy9c6HocfXDhsxbuEmtKWMsvGbFkHA314+KcevZ7Z/FMaxrObGfNEVSL0yCqbUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apa9eX8n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4F7FD606A32C;
	Thu,  3 Dec 2026 12:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apa9eX8n
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 101F71F0089C;
	Thu,  3 Dec 2026 12:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300398;
	bh=RK9nGcfgnYKDEqvc1cegffb19USKUM6AchCzENK6AqE=;
	h=From:To:Cc:Subject:Date;
	b=apa9eX8nN1rzzwCp82T7Xln9AFGEPlllU0IxKyNW3FH3A7s2kTBQOnKgaxJHgcnL8
	 np6Bg9qaN4d3q86VwByXqrUh3+lQ7vk8IVtxcZ3ggxZskmN9YNBjZrYCb83OUlTGH3
	 4tV2TBT5Q6WW/f9wfIlaVdGX8EmzX84f/6gTW/agc1IL3ZgF01XMGg1OcP7rtHUzZt
	 lnreQjQuP6JuBEDOqd3dquJkrxqVKrAVsu7ke89f2m4ACmicNNke0nZFMZ2ExtOcTq
	 jD3R+YIG1mc3os/F5iEtWCLWQLUP4z/rymJUbS7RFa3kV7RMex6VCL/KlJdPnh375u
	 M0iq7WYQ0zUQQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-bugs@googlegroups.com, Krystian Kaniewski <krystianmkaniewski@gmail.com>, "Christian Brauner" <brauner@kernel.org>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>, "James Morris" <jmorris@namei.org>, <linux-fsdevel@vger.kernel.org>, <linux-integrity@vger.kernel.org>, <linux-security-module@vger.kernel.org>, "Paul Moore" <paul@paul-moore.com>, "Roberto Sassu" <roberto.sassu@huawei.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Mimi Zohar" <zohar@linux.ibm.com>
Cc: eric.snowberg@oracle.com, jack@suse.cz, syzbot@lists.linux.dev
Subject: [PATCH] ima: annotate iint->mutex per filesystem type and stacking depth
Message-ID: <4281b2df-1f40-4c78-ae36-c5f1b05df7ee@mail.kernel.org>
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
Date: Thu,  3 Dec 2026 12:19:58 +0000 (UTC)

From: Krystian Kaniewski <krystianmkaniewski@gmail.com>

ima_iint_lockdep_annotate() currently assigns a global lockdep class
ima_iint_mutex_key[depth] indexed solely by inode->i_sb->s_stack_depth.
Consequently, all non-stacked filesystems (s_stack_depth == 0) share the
same lockdep class for iint->mutex, allowing lockdep to falsely bridge lock
dependencies across unrelated filesystems.

With a custom IMA FILE_CHECK policy measuring files across filesystems,
lockdep observes a false circular dependency cycle between overlayfs, ext4,
and sysfs: overlayfs directory creation links ovl_i_mutex_dir_key to ext4
sb_writers, opening an ext4 file with O_TRUNC links sb_writers to
ima_iint_mutex_key[0] in process_measurement(), opening /sys/power/resume
with O_RDWR links the same ima_iint_mutex_key[0] to kernfs of->mutex via
integrity_kernel_read(), and writing an overlayfs path to /sys/power/resume
acquires ovl_i_mutex_dir_key while holding of->mutex in resume_store().

Fix this by adding per-filesystem-type lockdep keys
i_ima_iint_key[FILESYSTEM_MAX_STACK_DEPTH + 1] (guarded by CONFIG_IMA) to
struct file_system_type and updating ima_iint_lockdep_annotate() to set the
class of iint->mutex to &sb->s_type->i_ima_iint_key[depth]. This isolates
iint->mutex across unrelated filesystems, breaks the false cycle between
ext4 and sysfs, and preserves distinct lockdep classes for each stacking
layer (including nested overlayfs and pseudo-filesystems with s_stack_depth
== FILESYSTEM_MAX_STACK_DEPTH).

Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+da1d15f707a556f6e48c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=da1d15f707a556f6e48c
Link: https://syzkaller.appspot.com/ai_job?id=f0feaef1-2d84-47cc-908f-143543aa7da9
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>

---
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 5b3a100ab..8fd02c303 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -2323,6 +2323,9 @@ struct file_system_type {
 	struct lock_class_key i_mutex_key;
 	struct lock_class_key invalidate_lock_key;
 	struct lock_class_key i_mutex_dir_key;
+#ifdef CONFIG_IMA
+	struct lock_class_key i_ima_iint_key[FILESYSTEM_MAX_STACK_DEPTH + 1];
+#endif
 
 	struct lock_class_key d_lookup_key;
 };
diff --git a/security/integrity/ima/ima_iint.c b/security/integrity/ima/ima_iint.c
index 00b249101..9372a2eec 100644
--- a/security/integrity/ima/ima_iint.c
+++ b/security/integrity/ima/ima_iint.c
@@ -32,26 +32,26 @@ struct ima_iint_cache *ima_iint_find(struct inode *inode)
 	return ima_inode_get_iint(inode);
 }
 
-#define IMA_MAX_NESTING (FILESYSTEM_MAX_STACK_DEPTH + 1)
-
 /*
- * It is not clear that IMA should be nested at all, but as long is it measures
- * files both on overlayfs and on underlying fs, we need to annotate the iint
- * mutex to avoid lockdep false positives related to IMA + overlayfs.
- * See ovl_lockdep_annotate_inode_mutex_key() for more details.
+ * Annotate the iint mutex per filesystem type and stacking depth to avoid
+ * lockdep false positives across unrelated filesystems as well as between
+ * stacked filesystems (e.g. overlayfs, including nested overlayfs) and their
+ * underlying filesystems.
+ * See lockdep_annotate_inode_mutex_key() and
+ * ovl_lockdep_annotate_inode_mutex_key() for more details.
  */
 static inline void ima_iint_lockdep_annotate(struct ima_iint_cache *iint,
 					     struct inode *inode)
 {
 #ifdef CONFIG_LOCKDEP
-	static struct lock_class_key ima_iint_mutex_key[IMA_MAX_NESTING];
-
-	int depth = inode->i_sb->s_stack_depth;
+	struct super_block *sb = inode->i_sb;
+	struct file_system_type *type = sb->s_type;
+	int depth = sb->s_stack_depth;
 
-	if (WARN_ON_ONCE(depth < 0 || depth >= IMA_MAX_NESTING))
+	if (WARN_ON_ONCE(depth < 0 || depth > FILESYSTEM_MAX_STACK_DEPTH))
 		depth = 0;
 
-	lockdep_set_class(&iint->mutex, &ima_iint_mutex_key[depth]);
+	lockdep_set_class(&iint->mutex, &type->i_ima_iint_key[depth]);
 #endif
 }
 


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
The person who has signed off on the patch is responsible for
addressing comments.
syzbot engineers can be reached at syzkaller@googlegroups.com.
