Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207544;
	b=TyC5ncfLYT5CkUd4BbLZ3Je8v2oKKn+8x1QGzsh2S5tgq7hCNx0S2pF1X/Mo3KTy5fLJ
	 ZMkpZ3vJT+l6jN0WmVJLQauU4NYMF9ltzdlxWDSNb4PEtLQfk6N0Ilh2XnelRzOshetVd
	 V82YTaivlm9PP+ao2yxGZ0amTS5KYEBe4q1r28YSCNeQ130ubFiNRMEj2aYe7fzTmNu85
	 Nzxmgoq112KMCRAOvceUFCoSaGqccjPDuw190d2/91X8fzPNxU6SUJ858fug3Xt8iJqBE
	 omxAmcFWYKNW7upHuZfE8pRuSN1fspzP8v8wOK5p2bnDe7tqIuUdezp5UOwwKdw5XGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=uW6iU6bFrip1B0PeEret8nWLsJM43fks3isy0Erp7JE=;
	b=gAdjru4P8Ydh4K5bqgSonHdL2t+8Qc0qw+oBtfzoElv9Q0qAA39IsBzZg5Ebh0czvnmu
	 v0nwQYjDQkZd3Axr+F0boPqojWOOIPL9p7mjZeYo+ZBZxFVEpAd29gVB8W0BbRi/3c+I8
	 1YAjbFhTkavIixWrHPfYjJimNJ1ss/2qAaBzgX1CIm8Umx6VPQy0hJvn26bUtGtcpr/GU
	 e7FydKj5yy3u2EunIXDTKlu8DsZQJOawYHXGAFgs++Hp3zEJXBSdm5NayBA9Si+b/BNyG
	 fcqOaYIIEINbA7bnXuOEKf/7axu1ZvYDWf1y/LxG/FSA3DVUybYOdgjGh6q8RcimGCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNunj+Wq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D2A6A606A31A
	for <syzbot@lists.linux.dev>; Fri, 25 Dec 2026 14:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNunj+Wq
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4E2821F000D9;
	Fri, 25 Dec 2026 14:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798207544;
	bh=uW6iU6bFrip1B0PeEret8nWLsJM43fks3isy0Erp7JE=;
	h=From:To:Cc:Subject:Date;
	b=bNunj+WqtIvq1n4ovxwX5KHItAaLHHhtEmEozC9tkRd7ppyU7vwX4TxZG7vsK/Wp1
	 8w9VIigsDpU7ua2ptosNTXfDwYh6gFGp1saOTtg4DvzOIsziGBFHDNNci9lic0KM3x
	 v4fgShXdxF97gLTcUJlIkNJFigoRwYy5sdvNV9YwZX29Zcl+3OdVYanNLwLb8sMSx4
	 /V5kMyIjhd4tzAD0gLVkJrawonSKqBysVHrqOd1gUaFj4fgOxXyNJc3QTljm/F/CPU
	 11tHx3BG91UlknhdfH7+n/Ka5xy9d3rCXZ5MCSHItYMsVVI4ip5j6ypR1TA04MU6/j
	 YiKPYH2Hu0QFg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] ocfs2/cluster: free default configfs groups on release
Message-ID: <d76fc987-f751-46ef-93fb-3ee761b31f25@mail.kernel.org>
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
Date: Fri, 25 Dec 2026 14:05:44 +0000 (UTC)

When a cluster directory is created in configfs,
o2nm_cluster_group_make_group() dynamically allocates both a struct
o2nm_node_group and a struct o2hb_heartbeat_group (via o2hb_alloc_hb_set())
and attaches them as default subgroups of cluster->cl_group. When the
cluster directory is removed, or when configfs_mkdir() unwinds after
link_group(), o2nm_cluster_group_drop_item() calls
configfs_remove_default_groups() to drop the default groups' references.
However, neither o2hb_heartbeat_group_type nor o2nm_node_group_type defines
ct_item_ops with a release callback, so config_item_cleanup() clears
ci_name and returns without freeing either object. As a result, both
allocations are leaked on cluster teardown, triggering kmemleak reports of
unreferenced objects allocated in o2hb_alloc_hb_set() via
o2nm_cluster_group_make_group().

Add static const struct configfs_item_operations tables with release
callbacks to both default group types. In fs/ocfs2/cluster/heartbeat.c,
define o2hb_heartbeat_group_release() calling the existing
o2hb_free_hb_set() helper and assign it via
o2hb_heartbeat_group_type.ct_item_ops. In fs/ocfs2/cluster/nodemanager.c,
re-enable to_o2nm_node_group() by removing its #if 0 guard, define
o2nm_node_group_release() to kfree() the struct o2nm_node_group, and assign
it via o2nm_node_group_type.ct_item_ops. Also initialize ns->ns_group with
config_group_init_type_name() before calling configfs_add_default_group()
in o2nm_cluster_group_make_group().

Freeing each default group from its own release callback rather than from
o2nm_cluster_release() ensures each allocation is freed only once its own
config_item reference count drops to zero, avoiding premature frees if
another reference outlives the parent cluster. o2hb_free_hb_set() remains
unchanged because o2nm_cluster_group_make_group() still calls it on its
pre-registration allocation failure path.

Fixes: a7f6a5fb4bde ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+9920ce8b8f9a33afffaa@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9920ce8b8f9a33afffaa
Link: https://syzkaller.appspot.com/ai_job?id=1d8c910f-41d0-4ca8-b05a-3e4cb35044a1
To: "Joel Becker" <jlbec@evilplan.org>
To: "Joseph Qi" <joseph.qi@linux.alibaba.com>
To: "Mark Fasheh" <mark@fasheh.com>
To: <ocfs2-devel@lists.linux.dev>
To: "Mark Fasheh" <mark.fasheh@oracle.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Christophe JAILLET" <christophe.jaillet@wanadoo.fr>
Cc: "Yufan Chen" <ericterminal@gmail.com>
Cc: "Heming Zhao" <heming.zhao@suse.com>
Cc: "Cen Zhang" <zzzccc427@gmail.com>

---
diff --git a/fs/ocfs2/cluster/heartbeat.c b/fs/ocfs2/cluster/heartbeat.c
index 7a18e71b5..a9eb3c636 100644
--- a/fs/ocfs2/cluster/heartbeat.c
+++ b/fs/ocfs2/cluster/heartbeat.c
@@ -2373,7 +2373,17 @@ static const struct configfs_group_operations o2hb_heartbeat_group_group_ops = {
 	.drop_item	= o2hb_heartbeat_group_drop_item,
 };
 
+static void o2hb_heartbeat_group_release(struct config_item *item)
+{
+	o2hb_free_hb_set(to_config_group(item));
+}
+
+static const struct configfs_item_operations o2hb_heartbeat_group_item_ops = {
+	.release	= o2hb_heartbeat_group_release,
+};
+
 static const struct config_item_type o2hb_heartbeat_group_type = {
+	.ct_item_ops	= &o2hb_heartbeat_group_item_ops,
 	.ct_group_ops	= &o2hb_heartbeat_group_group_ops,
 	.ct_attrs	= o2hb_heartbeat_group_attrs,
 	.ct_owner	= THIS_MODULE,
diff --git a/fs/ocfs2/cluster/nodemanager.c b/fs/ocfs2/cluster/nodemanager.c
index 91f8fcc61..0389966a6 100644
--- a/fs/ocfs2/cluster/nodemanager.c
+++ b/fs/ocfs2/cluster/nodemanager.c
@@ -419,14 +419,12 @@ struct o2nm_node_group {
 	/* some stuff? */
 };
 
-#if 0
 static struct o2nm_node_group *to_o2nm_node_group(struct config_group *group)
 {
 	return group ?
 		container_of(group, struct o2nm_node_group, ns_group)
 		: NULL;
 }
-#endif
 
 static ssize_t o2nm_cluster_attr_write(const char *page, ssize_t count,
                                        unsigned int *val)
@@ -652,7 +650,19 @@ static const struct configfs_group_operations o2nm_node_group_group_ops = {
 	.drop_item	= o2nm_node_group_drop_item,
 };
 
+static void o2nm_node_group_release(struct config_item *item)
+{
+	struct o2nm_node_group *ns = to_o2nm_node_group(to_config_group(item));
+
+	kfree(ns);
+}
+
+static const struct configfs_item_operations o2nm_node_group_item_ops = {
+	.release	= o2nm_node_group_release,
+};
+
 static const struct config_item_type o2nm_node_group_type = {
+	.ct_item_ops	= &o2nm_node_group_item_ops,
 	.ct_group_ops	= &o2nm_node_group_group_ops,
 	.ct_owner	= THIS_MODULE,
 };
@@ -712,10 +722,10 @@ static struct config_group *o2nm_cluster_group_make_group(struct config_group *g
 
 	config_group_init_type_name(&cluster->cl_group, name,
 				    &o2nm_cluster_type);
-	configfs_add_default_group(&ns->ns_group, &cluster->cl_group);
-
 	config_group_init_type_name(&ns->ns_group, "node",
 				    &o2nm_node_group_type);
+
+	configfs_add_default_group(&ns->ns_group, &cluster->cl_group);
 	configfs_add_default_group(o2hb_group, &cluster->cl_group);
 
 	rwlock_init(&cluster->cl_nodes_lock);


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
