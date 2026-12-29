Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576844;
	b=SrA6Pw/kH18wJ8joB7g+kXG4KLrsngNlAcEzOajkTBgR0g57dMjWFmM46WIyIB3Y1TIy
	 HAxKED0f6mj8y+Ac6qkGCywKUso/onxCcscqXrfx+l9Jx9/fW5fSmLQ0bQ1hLjm4Kx+dM
	 L08B7JBCD0ZEKKFH1UXXJI5tHiBwk1W89GvcWqo0Q2LA62BF5IaXUPjLAH6d5IMbCdbgw
	 2e1V2xtfeo4ocdJS68CNDXi/ojttzdqNqQdToddfJQ3jFu1b3w+eehN7t/msYqS146dy/
	 PEe2o+Mk1Vc/SzSFMPomoapS6sHSGvfXmCUncOP0StIiuJMMEXy7LDOlIIJmJmti7Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=PxSnMCfWn75jY1tZDJQN0WKw8j8Yi5/BPE5BhU5cNBI=;
	b=TeYEnQIRaqT8k3A9NJpoRqNDfrbDhiBWH+fXWa7arHJeRZA+4rYzNhw/+di8CocSxTYF
	 pFdZGDUiK8HV0zLcP4MtKqUoljL0YcE4dNJOYAfyEqeP5BQPYl60MYz24L04Wq7LUYzFB
	 xZ1wv4X4NSCsu0gAGV+a9//HUB++b5/GtwKaGyAWUDI4JHvjpP3ML7rU4LdvitYYZKgON
	 OqOY00Na15k3V9q+txSrhAaNY2T3q5OUsUmidMhUDQh3irIQBHRtVJSdRciZbGtDBK1B4
	 4Di4WPVsEXfjlGaxuUbzN6Ug6zpXycGVhg/Uy+po03zg9jyVlAjgQmFCoyLF6U1+LVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bad6XJty;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E276A606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 20:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bad6XJty
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6C4F11F000D9;
	Tue, 29 Dec 2026 20:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798576843;
	bh=PxSnMCfWn75jY1tZDJQN0WKw8j8Yi5/BPE5BhU5cNBI=;
	h=From:To:Cc:Subject:Date;
	b=Bad6XJtyK/N3S65TsK0gmlKogX6oWw55CU8mu+0dIrgbZ4iqN4F54rRjklAl19YYL
	 PlPumtDxNtHwATn6+bxprtdd5mOgAGflKR6sPKk7Xqyia//feQdF+D6zq699ZVpdZ9
	 /ltQX6q904v1b70ymco+w96x3XDmKZC5YyH28qgwyMxEaEFsAjT3XMSNMF4HYWAbWA
	 xs4r5LC2vi3++jGkQazemvhH7cqCH5Bs7nAR/mScMFyaDKO5LL5me5VquKo4/y8NOw
	 QZ13ON79P6jLjMZuHWrKDf/+sxuwnY8w3+6K4lgX1wDjOOHK6LBqz3hp6HfOtFSonK
	 nAV1EdSlH0Otg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] smb: client: fix double credit return race on send failure
Message-ID: <06865800-aaef-4379-9351-25380a7a1843@mail.kernel.org>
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
Date: Tue, 29 Dec 2026 20:40:43 +0000 (UTC)

A send failure in compound_send_recv() can return credits twice and trigger
the WARN_ON_ONCE(server->in_flight == 0) warning in smb2_add_credits(),
followed by an underflow of the unsigned server->in_flight counter. Because
allocate_mid() and smb2_get_mid_entry() add a MID to server->pending_mid_q
before setup, signing, and smb_send_rqst() complete, receive and teardown
paths (cifs_demultiplex_thread(), is_smb_response(), and
clean_demultiplex_info()) can look up or drain the MID without holding
cifs_server_lock() and run mid_execute_callback(). When smb_send_rqst()
fails (for example, on a TCP reset), delete_mid() neither checks nor clears
mid->callback, so both mid_execute_callback() and the unconditional
add_credits() call in compound_send_recv() can decrement server->in_flight
for the same request. The same race exists for CIFS_NO_SRV_RSP requests,
partial compound setup_request() failures, and the reverse ordering where a
find-mid lookup takes a reference before dequeue_mid() sets deleted_from_q.
In cifs_call_async(), a concurrent callback can also free the MID and
callback data or return credits while the sender is handling a failed
smb_send_rqst().

Add mid_clear_callback() in fs/smb/client/cifsglob.h to atomically read and
clear mid->callback under mid->mid_lock, pairing with
mid_execute_callback() so at most one side owns callback execution and
credit accounting. Defer pending_mid_q insertion until after requests are
fully initialized: initialize qhead in alloc_mid() and
smb2_mid_entry_alloc(), remove list insertion from allocate_mid() and
smb2_get_mid_entry(), and switch signing and partial setup_request() error
paths from delete_mid() to release_mid(). In compound_send_recv(), queue
the MIDs as a batch only after setting mid_state and callbacks, and for
CIFS_NO_SRV_RSP skip queuing and mark deleted_from_q = true.

On send failure in compound_send_recv(), call mid_clear_callback() before
delete_mid() while still holding the MID reference. Zero credits[i].value
for any MID whose callback was already claimed, revert the current MID and
sequence number only if at least one MID was cancelled, and use
add_credits_and_wake_if() instead of add_credits() because add_credits()
unconditionally decrements server->in_flight even when credits->value is
zero. Also restore checking mid->callback under mid->mid_lock instead of
mid_state in the interrupted-wait cancellation loop.

In cifs_call_async(), record the send timestamp and take a local reference
with smb_get_mid() before queuing the MID onto pending_mid_q, releasing it
with release_mid() before unlocking the server so the MID cannot be freed
before the error path inspects it. On send failure, call
mid_clear_callback(): if it returns true, revert the MID and sequence
number and call delete_mid() so the sender returns credits and reports the
error; otherwise reset rc to 0 so neither cifs_call_async() nor its callers
double-return credits or touch callback data already owned by the callback.

Fixes: ee258d79159a ("CIFS: Move credit processing to mid callbacks for SMB3")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+e039d4778555b520754a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e039d4778555b520754a
Link: https://syzkaller.appspot.com/ai_job?id=28657f0f-31b0-4290-9b0f-dbb097c6987a
To: "Namjae Jeon" <linkinjeon@kernel.org>
To: <linux-cifs@vger.kernel.org>
To: "Paulo Alcantara" <pc@manguebit.org>
To: <samba-technical@lists.samba.org>
To: "Pavel Shilovsky" <pshilov@microsoft.com>
Cc: "Bharath SM" <bharathsm@microsoft.com>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>
Cc: "Shyam Prasad N" <sprasad@microsoft.com>
Cc: "Tom Talpey" <tom@talpey.com>

---
diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 3bfa9b1ba..e562f1f39 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -2356,6 +2356,23 @@ static inline void mid_execute_callback(struct TCP_Server_Info *server,
 		callback(server, mid);
 }
 
+/*
+ * Atomically disarm mid callback without executing it.
+ * Returns true if the caller claimed ownership of the callback, or false if
+ * mid_execute_callback() already claimed it.
+ */
+static inline bool mid_clear_callback(struct mid_q_entry *mid)
+{
+	mid_callback_t callback;
+
+	spin_lock(&mid->mid_lock);
+	callback = mid->callback;
+	mid->callback = NULL;
+	spin_unlock(&mid->mid_lock);
+
+	return callback != NULL;
+}
+
 #define CIFS_REPARSE_SUPPORT(tcon) \
 	((tcon)->posix_extensions || \
 	 (le32_to_cpu((tcon)->fsAttrInfo.Attributes) & \
diff --git a/fs/smb/client/smb1transport.c b/fs/smb/client/smb1transport.c
index 42e95cc1b..2c0766e1b 100644
--- a/fs/smb/client/smb1transport.c
+++ b/fs/smb/client/smb1transport.c
@@ -45,6 +45,7 @@ alloc_mid(const struct smb_hdr *smb_buffer, struct TCP_Server_Info *server)
 
 	temp = mempool_alloc(&cifs_mid_pool, GFP_NOFS);
 	memset(temp, 0, sizeof(struct mid_q_entry));
+	INIT_LIST_HEAD(&temp->qhead);
 	refcount_set(&temp->refcount, 1);
 	spin_lock_init(&temp->mid_lock);
 	temp->mid = get_mid(smb_buffer);
@@ -95,9 +96,6 @@ static int allocate_mid(struct cifs_ses *ses, struct smb_hdr *in_buf,
 	*ppmidQ = alloc_mid(in_buf, ses->server);
 	if (*ppmidQ == NULL)
 		return -ENOMEM;
-	spin_lock(&ses->server->mid_queue_lock);
-	list_add_tail(&(*ppmidQ)->qhead, &ses->server->pending_mid_q);
-	spin_unlock(&ses->server->mid_queue_lock);
 	return 0;
 }
 
@@ -200,7 +198,7 @@ cifs_setup_request(struct cifs_ses *ses, struct TCP_Server_Info *server,
 		return ERR_PTR(rc);
 	rc = cifs_sign_rqst(rqst, server, &mid->sequence_number);
 	if (rc) {
-		delete_mid(server, mid);
+		release_mid(server, mid);
 		return ERR_PTR(rc);
 	}
 	return mid;
diff --git a/fs/smb/client/smb2transport.c b/fs/smb/client/smb2transport.c
index 7c4b5faf9..bcb7858ae 100644
--- a/fs/smb/client/smb2transport.c
+++ b/fs/smb/client/smb2transport.c
@@ -625,6 +625,7 @@ smb2_mid_entry_alloc(const struct smb2_hdr *shdr,
 
 	temp = mempool_alloc(&cifs_mid_pool, GFP_NOFS);
 	memset(temp, 0, sizeof(struct mid_q_entry));
+	INIT_LIST_HEAD(&temp->qhead);
 	refcount_set(&temp->refcount, 1);
 	spin_lock_init(&temp->mid_lock);
 	temp->mid = le64_to_cpu(shdr->MessageId);
@@ -687,9 +688,6 @@ smb2_get_mid_entry(struct cifs_ses *ses, struct TCP_Server_Info *server,
 	*mid = smb2_mid_entry_alloc(shdr, server);
 	if (*mid == NULL)
 		return -ENOMEM;
-	spin_lock(&server->mid_queue_lock);
-	list_add_tail(&(*mid)->qhead, &server->pending_mid_q);
-	spin_unlock(&server->mid_queue_lock);
 
 	return 0;
 }
@@ -743,7 +741,7 @@ smb2_setup_request(struct cifs_ses *ses, struct TCP_Server_Info *server,
 	rc = smb2_sign_rqst(rqst, server);
 	if (rc) {
 		revert_current_mid_from_hdr(server, shdr);
-		delete_mid(server, mid);
+		release_mid(server, mid);
 		return ERR_PTR(rc);
 	}
 
diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index ea1f4fe42..c9371cf0f 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -748,25 +748,38 @@ cifs_call_async(struct TCP_Server_Info *server, struct smb_rqst *rqst,
 	mid->handle = handle;
 	mid->mid_state = MID_REQUEST_SUBMITTED;
 
+	/*
+	 * Need to store the time in mid and take a local reference before
+	 * queuing and calling I/O. For call_async, an I/O response may come
+	 * back, execute the callback, and drop the initial ref on another
+	 * thread.
+	 */
+	cifs_save_when_sent(mid);
+	smb_get_mid(mid);
+
 	/* put it on the pending_mid_q */
 	spin_lock(&server->mid_queue_lock);
 	list_add_tail(&mid->qhead, &server->pending_mid_q);
 	spin_unlock(&server->mid_queue_lock);
 
-	/*
-	 * Need to store the time in mid before calling I/O. For call_async,
-	 * I/O response may come back and free the mid entry on another thread.
-	 */
-	cifs_save_when_sent(mid);
 	rc = smb_send_rqst(server, 1, rqst, flags);
 
 	if (rc < 0) {
-		revert_current_mid(server, mid->credits);
-		server->sequence_number -= 2;
-		delete_mid(server, mid);
+		if (mid_clear_callback(mid)) {
+			revert_current_mid(server, mid->credits);
+			server->sequence_number -= 2;
+			delete_mid(server, mid);
+		} else {
+			/*
+			 * mid_execute_callback() already claimed the callback,
+			 * which owns the initial mid ref, credits, and cbdata.
+			 */
+			rc = 0;
+		}
 		cond_sock_shutdown(server);
 	}
 
+	release_mid(server, mid);
 	cifs_server_unlock(server);
 
 	if (rc == 0)
@@ -989,7 +1002,7 @@ compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 		if (IS_ERR(mid[i])) {
 			revert_current_mid(server, i);
 			for (j = 0; j < i; j++)
-				delete_mid(server, mid[j]);
+				release_mid(server, mid[j]);
 			cifs_server_unlock(server);
 
 			/* Update # of requests on wire to server */
@@ -1011,18 +1024,37 @@ compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 		else
 			mid[i]->callback = cifs_compound_last_callback;
 	}
+
+	if (!(flags & CIFS_NO_SRV_RSP)) {
+		spin_lock(&server->mid_queue_lock);
+		for (i = 0; i < num_rqst; i++)
+			list_add_tail(&mid[i]->qhead, &server->pending_mid_q);
+		spin_unlock(&server->mid_queue_lock);
+	} else {
+		for (i = 0; i < num_rqst; i++)
+			mid[i]->deleted_from_q = true;
+	}
+
 	rc = smb_send_rqst(server, num_rqst, rqst, flags);
 
 	for (i = 0; i < num_rqst; i++)
 		cifs_save_when_sent(mid[i]);
 
 	if (rc < 0) {
-		revert_current_mid(server, num_rqst);
-		server->sequence_number -= 2;
+		unsigned int cancelled = 0;
+
 		for (i = 0; i < num_rqst; i++) {
+			if (mid_clear_callback(mid[i]))
+				cancelled++;
+			else
+				credits[i].value = 0;
 			delete_mid(server, mid[i]);
 			cancelled_mid[i] = true;
 		}
+		if (cancelled) {
+			revert_current_mid(server, cancelled);
+			server->sequence_number -= 2;
+		}
 		cond_sock_shutdown(server);
 	}
 
@@ -1034,7 +1066,7 @@ compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 	 */
 	if (rc < 0 || (flags & CIFS_NO_SRV_RSP)) {
 		for (i = 0; i < num_rqst; i++)
-			add_credits(server, &credits[i], optype);
+			add_credits_and_wake_if(server, &credits[i], optype);
 		goto out;
 	}
 
@@ -1084,8 +1116,7 @@ compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 			send_cancel(ses, server, &rqst[i], mid[i], xid);
 			spin_lock(&mid[i]->mid_lock);
 			mid[i]->wait_cancelled = true;
-			if (mid[i]->mid_state == MID_REQUEST_SUBMITTED ||
-			    mid[i]->mid_state == MID_RESPONSE_RECEIVED) {
+			if (mid[i]->callback) {
 				mid[i]->callback = cifs_cancelled_callback;
 				cancelled_mid[i] = true;
 				credits[i].value = 0;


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
