Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969802;
	b=oHOY43cD6IB+UmNPs+7Cd1rXin4vFvHF/nXTEjY4KUCDjZxfg9M6Op8yVORAF00TRY9P
	 FyrfFRgzkhcj/PbisEsubQEamgYYTgmlJSi0BA3Toi9vsTmWfHNosqTF33QyPH//IChd8
	 ZwKzMVGFtgz/odrxFJrBcPN0vGYMd4cbcxYNOI3Lbmy32dhbH554RsCvJXZ4W8YdVIf+R
	 LV1jXInJeCYTSYzOATznfmKhy+6Ud/F4R1EEerZZGYITd1fS00B++sKyRBUxGh34djRFB
	 o1/6hX3jHEoxpdtTiSvErJ37k3Py3I9j4O2xkA7FeKgLutP0MGG3ciEWZ1qlzKmqBSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=V9v0MFTJMju5zKp/UUSTyUd3sWBzoE1DGesTLIvBFhM=;
	b=zrhAD+GUPNPmozbwczea2Gh3VEDQcpkksE9nxAlKInNpKdi4qC47pJ8v+C8EFHqVOQ+B
	 hUFPtmdQEkIntqXTjechj8+8mEVk2VtR0R606nKNY+/11GS80ulvOeRs03rpDwA2q12wA
	 Sc4TDf+sVByOpaxM2poHlsG8Qji8y6kiBD4lRg/xc2ZOlhx+xGrGP7oUXKwauO1pk4uIZ
	 dBLC9jta0wXPpMJOaiq8wODwY6Qg1FlDsGxCLAaD5nX8guPVHL0OxW0PK2VAuA8m3V7Nj
	 vz3bBEX0Vj0P+Vnu9WDbdsrgiIHUrcae/x2d11KNtKzRwE70cAZNbdjZ2AzLr+TXKjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFDuZRzK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B2521606A31A
	for <syzbot@lists.linux.dev>; Tue, 22 Dec 2026 20:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFDuZRzK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 68ADD1F000D9;
	Tue, 22 Dec 2026 20:03:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969802;
	bh=V9v0MFTJMju5zKp/UUSTyUd3sWBzoE1DGesTLIvBFhM=;
	h=From:To:Cc:Subject:Date;
	b=EFDuZRzKJc4RIJE3gpev/dhXDg0GMoHAOxMgIyL+KFSt8Kh7btxiVwaBJ2VGhD3Pr
	 Ca+9fTzd8I4tPtzl+wzY5McmHSuYDLUm5ZluCndRsvetj3TIjntnN0U4YMmQKQeHWy
	 saZqVLMWX/VDG1bwN9rrejkoqRbzUcgUb0FpKXfw57XpS6VwUKUcoDePUfytckoIHz
	 BIj7NUwFa5ZkVbSruimIBiJObjkG8GgpCb5XkwRUpPuSBSK9GCx+EYKWDfQ7NSvFiB
	 ZSWu0SBnDZzj5WF75vN10HNq2apfgV7+khQ33+h/NiHF4YSejvWclZHp8AKd1pXNsh
	 fcdystg3w0q5Q==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: immersa.bartosz.chronowski@gmail.com, nogikh@google.com, syzbot@lists.linux.dev
Subject: [PATCH RFC v2] dm: reject empty request-based tables on bio-based devices
Message-ID: <4408819f-d75e-44ca-bae5-8e5b4687d032@mail.kernel.org>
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
Date: Tue, 22 Dec 2026 20:03:22 +0000 (UTC)

In dm_table_determine_type(), the request-based verification path
overwrites t->type with the live table's type when the new table's device
list is empty. If a bio-based mapped_device is active and userspace loads
an empty request-based table such as a multipath target with zero priority
groups, the target retains its request-mode private state while t->type is
overwritten from DM_TYPE_REQUEST_BASED to DM_TYPE_BIO_BASED (or
DM_TYPE_DAX_BIO_BASED). This hides the type mismatch from the
is_valid_type() check in table_load() and binds a request-based target onto
a bio-based device whose md->queue->requeue_work was never initialized.
Subsequent suspend calls multipath_presuspend(), which reaches
dm_mq_kick_requeue_list() on the uninitialized requeue_work, triggering
debugobjects and workqueue warnings ("ODEBUG: assert_init not available"
and warnings in __queue_delayed_work() and __queue_work()).

Remove the live_table type inheritance from the request-based path in
dm_table_determine_type() while keeping the early return when the device
list is empty. Since DM_TYPE_REQUEST_BASED is the only request-based mode,
preserving t->type ensures table_load() rejects incompatible bio-based
devices while still allowing valid empty request-based tables.

This patch and commit description were prepared with automated assistance.

Fixes: 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an empty table is loaded")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+f6d204856e6c74e2d2e6@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f6d204856e6c74e2d2e6
Link: https://syzkaller.appspot.com/ai_job?id=c0f134f3-ddd1-4b0a-86af-3e6d6aaa2d9e
To: "Alasdair Kergon" <agk@redhat.com>
To: "Benjamin Marzinski" <bmarzins@redhat.com>
To: <dm-devel@lists.linux.dev>
To: "Mikulas Patocka" <mpatocka@redhat.com>
To: "Mike Snitzer" <snitzer@kernel.org>
Cc: <stable@vger.kernel.org>

---
v2:
- Removed the drivers/md/dm-mpath.c nopath_timer change and kept only the
drivers/md/dm-table.c fix
- Updated the commit description to remove the nopath_timer rationale and
focus on the empty request-based table admission defect
- Expressed generated-content disclosure as ordinary prose instead of using
an Assisted-by trailer

v1:
https://lore.kernel.org/all/68b311bf-3ee8-468c-948b-8afecfe64768@mail.kernel.org/T/
---
diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
index 48f25ab6b..a95a0ecc0 100644
--- a/drivers/md/dm-table.c
+++ b/drivers/md/dm-table.c
@@ -983,16 +983,8 @@ static int dm_table_determine_type(struct dm_table *t)
 		return -EINVAL;
 	}
 
-	if (list_empty(devices)) {
-		int srcu_idx;
-		struct dm_table *live_table = dm_get_live_table(t->md, &srcu_idx);
-
-		/* inherit live table's type */
-		if (live_table)
-			t->type = live_table->type;
-		dm_put_live_table(t->md, srcu_idx);
+	if (list_empty(devices))
 		return 0;
-	}
 
 	ti = dm_table_get_immutable_target(t);
 	if (!ti) {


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
