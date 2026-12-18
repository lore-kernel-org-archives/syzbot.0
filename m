Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617851;
	b=EA2iNUERu538iPk4D5OUaK3ANFqHye4HSvl3MUw887JXxjkXmVcNLZBPTbJX0jyigSgl
	 ij8LJxfmNBZ++YgFkGBBVEWMPWL5y1MXVpRcJFiF92s1e6erEwHH2r3XiBdmryLgcug4/
	 r5GA6o4i4agCq4Kte4PJDgYjuhinHJNYqxOwnu7WQa1t7IzlKHrpb2++HMo6O+3bxfcRy
	 mUJWwbMGwlqCFVmeJdEro+NXRTiDA/yaBwpe33J+S+xha1AnGRbCiBt4+n4HUoSSpIp5A
	 OOKqq8GvEmL4f14C+HvldRtrxlzsZMlSebDOIZQCLyoifE91aSilfrqH7eoW/vXMCqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617851;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=dMNnd+iA1ym+522lDEj2RUQMg5E4t5h9JGz69qf+mmM=;
	b=4tHWG2RXu0NYZKA9jeTZWOAT4X9BVaATwC8iXgv+b8NftAXxHF/5b3085TFjtfGiy4Dd
	 SgQC7QfdHzYUeZIFVzqaoEDdrVqQKDid4KufHNka+UnSWMjya3KOiNdBBos8c+ihstwI4
	 cGpi4XH0kH7DOIN9b4SO7LS7p7o9M4cps/LzP4fIWwgDAiM+kQHw3W5rjEwzf3cb+OJrI
	 mFLIN9E5n643XkYZZPu2DvHbq/ju4BdNzYkb6VT6tGR2+MNrVhe67mU3vu6EX1DFA4Dfb
	 mygsh+eFoL/cmnbbqZPqUQPIPH97Wcj/m1r0jgimkt3QJrVWr+m5Nq32m2JabM1kl2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfbR8qen;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3D863606A32F
	for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 18:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfbR8qen
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A80641F000DA;
	Fri, 18 Dec 2026 18:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617850;
	bh=dMNnd+iA1ym+522lDEj2RUQMg5E4t5h9JGz69qf+mmM=;
	h=From:To:Cc:Subject:Date;
	b=FfbR8qenSwWcWZokkvZAuNz6gaLHJaUkkvKw9huQQ5CZg1TLyA91Qu7rYJdhORRRP
	 jE92SrqGvlV4n8yjAKvN4K1PwVGvOEen9uGnZPQFQXQ7Jvlp9D5XXHdbf2wasJbjNb
	 M8YGlKRSu4VqJhvAAVbQx1alA+LdY82r4hpfbhOxxKxWP6bH9LgqtO7unS/IkVkM3x
	 TUVt4ES+PERNq4Aho9mrjV6oleZb+6rZpsre/jDTyjThUzCCs7UDfLuukGh7IGiUu0
	 Ggk3sAVRzuQ4WQ8zfm92s6rB8JQBSaAxJeeGaj+F0QpX3gqRKRpYrjeFeQ6VIJGXHm
	 rQXhdK3kH7M7Q==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] jbd2: account for s_first in transaction limits and size checks
Message-ID: <d71a5e01-fb80-4961-85d7-23b55eba9c5a@mail.kernel.org>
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
Date: Fri, 18 Dec 2026 18:17:30 +0000 (UTC)

jbd2_journal_get_max_txn_bufs() computes the transaction buffer limit from
j_total_len minus j_fc_wbufsize without subtracting j_first. Meanwhile,
journal_check_superblock() checks s_first against j_total_len before
j_total_len is clamped to s_maxlen, and validates minimum journal length
and fast-commit blocks only on V2 superblocks without accounting for
s_first. jbd2_journal_initialize_fast_commit() likewise checks num_fc_blks
against j_last without subtracting j_first. As a result, a corrupted
superblock with a large s_first relative to s_maxlen passes mount-time
checks even though the usable journal space on an empty log is smaller than
j_max_transaction_buffers. Starting the first transaction then enters
__jbd2_log_wait_for_space() from add_transaction_credits(), finds no
transactions to reclaim or wait on, triggers WARN_ON(1), and aborts the
journal with -ENOSPC.

Subtract j_first in jbd2_journal_get_max_txn_bufs() so transaction buffer
limits match the usable normal ring size. In journal_check_superblock(),
validate that s_first is less than s_maxlen, require at least
JBD2_MIN_JOURNAL_BLOCKS - 1 usable blocks between s_first and s_maxlen for
both V1 and V2 superblocks (preserving valid 1024-block journals with
s_first set to 1), and account for s_first when checking fast-commit space.
Update jbd2_journal_initialize_fast_commit() to validate num_fc_blks
against j_last - j_first so enabling fast commits cannot underflow j_free
or shrink the normal ring below JBD2_MIN_JOURNAL_BLOCKS - 1 blocks, and
change jbd2_journal_get_num_fc_blks() to return u32 so large s_num_fc_blks
values do not sign-extend.

Fixes: 470decc613ab ("[PATCH] jbd2: initial copy of files from jbd")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+cb5c36ae3948a1b7ead5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cb5c36ae3948a1b7ead5
Link: https://syzkaller.appspot.com/ai_job?id=681e7428-1d2c-4267-919c-915f7fd59448
To: "Jan Kara" <jack@suse.cz>
To: <linux-ext4@vger.kernel.org>
To: "Theodore Ts'o" <tytso@mit.edu>
To: "Dave Kleikamp" <shaggy@austin.ibm.com>

---
diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index ee8c916cb..4aafd1509 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -1337,7 +1337,7 @@ static void journal_fail_superblock(journal_t *journal)
 static int journal_check_superblock(journal_t *journal)
 {
 	journal_superblock_t *sb = journal->j_superblock;
-	int num_fc_blks;
+	u32 first, maxlen, num_fc_blks;
 	int err = -EINVAL;
 
 	if (sb->s_header.h_magic != cpu_to_be32(JBD2_MAGIC_NUMBER) ||
@@ -1352,16 +1352,25 @@ static int journal_check_superblock(journal_t *journal)
 		return err;
 	}
 
-	if (be32_to_cpu(sb->s_maxlen) > journal->j_total_len) {
+	maxlen = be32_to_cpu(sb->s_maxlen);
+	first = be32_to_cpu(sb->s_first);
+
+	if (maxlen > journal->j_total_len) {
 		printk(KERN_WARNING "JBD2: journal file too short\n");
 		return err;
 	}
 
-	if (be32_to_cpu(sb->s_first) == 0 ||
-	    be32_to_cpu(sb->s_first) >= journal->j_total_len) {
+	if (first == 0 || first >= maxlen) {
 		printk(KERN_WARNING
 			"JBD2: Invalid start block of journal: %u\n",
-			be32_to_cpu(sb->s_first));
+			first);
+		return err;
+	}
+
+	if (maxlen - first < JBD2_MIN_JOURNAL_BLOCKS - 1) {
+		printk(KERN_ERR
+			"JBD2: Journal too short (blocks %u-%u).\n",
+			first, maxlen);
 		return err;
 	}
 
@@ -1380,13 +1389,14 @@ static int journal_check_superblock(journal_t *journal)
 		return err;
 	}
 
-	num_fc_blks = jbd2_has_feature_fast_commit(journal) ?
-				jbd2_journal_get_num_fc_blks(sb) : 0;
-	if (be32_to_cpu(sb->s_maxlen) < JBD2_MIN_JOURNAL_BLOCKS ||
-	    be32_to_cpu(sb->s_maxlen) - JBD2_MIN_JOURNAL_BLOCKS < num_fc_blks) {
-		printk(KERN_ERR "JBD2: journal file too short %u,%d\n",
-		       be32_to_cpu(sb->s_maxlen), num_fc_blks);
-		return err;
+	if (jbd2_has_feature_fast_commit(journal)) {
+		num_fc_blks = jbd2_journal_get_num_fc_blks(sb);
+		if (maxlen - first - (JBD2_MIN_JOURNAL_BLOCKS - 1) <
+		    num_fc_blks) {
+			printk(KERN_ERR "JBD2: journal file too short %u,%u\n",
+			       maxlen, num_fc_blks);
+			return err;
+		}
 	}
 
 	if (jbd2_has_feature_csum2(journal) &&
@@ -1439,7 +1449,8 @@ static int journal_revoke_records_per_block(journal_t *journal)
 
 static int jbd2_journal_get_max_txn_bufs(journal_t *journal)
 {
-	return (journal->j_total_len - journal->j_fc_wbufsize) / 3;
+	return (journal->j_total_len - journal->j_first -
+		journal->j_fc_wbufsize) / 3;
 }
 
 /*
@@ -2292,9 +2303,10 @@ jbd2_journal_initialize_fast_commit(journal_t *journal)
 	unsigned long long num_fc_blks;
 
 	num_fc_blks = jbd2_journal_get_num_fc_blks(sb);
-	if (num_fc_blks > journal->j_last)
+	if (num_fc_blks > journal->j_last - journal->j_first)
 		return -EFSCORRUPTED;
-	if (journal->j_last - num_fc_blks < JBD2_MIN_JOURNAL_BLOCKS)
+	if (journal->j_last - journal->j_first - num_fc_blks <
+	    JBD2_MIN_JOURNAL_BLOCKS - 1)
 		return -ENOSPC;
 
 	/* Are we called twice? */
diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
index 94f71291b..1b15e5386 100644
--- a/include/linux/jbd2.h
+++ b/include/linux/jbd2.h
@@ -1762,9 +1762,9 @@ static inline int jbd2_journal_has_csum_v2or3(journal_t *journal)
 	       jbd2_has_feature_csum3(journal);
 }
 
-static inline int jbd2_journal_get_num_fc_blks(journal_superblock_t *jsb)
+static inline u32 jbd2_journal_get_num_fc_blks(journal_superblock_t *jsb)
 {
-	int num_fc_blocks = be32_to_cpu(jsb->s_num_fc_blks);
+	u32 num_fc_blocks = be32_to_cpu(jsb->s_num_fc_blks);
 
 	return num_fc_blocks ? num_fc_blocks : JBD2_DEFAULT_FAST_COMMIT_BLOCKS;
 }


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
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
