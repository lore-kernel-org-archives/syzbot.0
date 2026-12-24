Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111827;
	b=RTcrghjMTDNLzyOGXG6hKxPSnlpwIkum5TCDwkJI3SHzkNLW8J2BUML/gh5GCaQOuZIV
	 B4jUR/bO4JGoYBtHbvK9hlWSTFdgUaIOfo/lHKOMEt8aOSj/AP1EMgJDa3HJPhqwlO0NI
	 S0f9M2/AgNZY52i2COsfDbONC7HaeVGZCyrcySkxtCHn/FNuD2lN6WQggnceEukDuwXf8
	 CfNbe5LV3cZvqdPE+Fz5wcVHhJCs0+lkYh/xchSWnnZOGokZF4y1hXsb1K6JDQjthwppJ
	 TXbi+NCJdCBybiylZ1gCm38CJGzqdlFOz/Pmw7ei/oHbz3tnIg8O81v/pHXx5yDM52w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111827;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=0vJp0lNL6XSr9PlWu74NhAt/5twaKSfWmfLO1eLrkYo=;
	b=cQlwK3uHBupIH3zpwEjOVW/OzbZBNItouTMn3JR8yQLvVjDVG0iipAJZToKcBdaEUSjA
	 9VORheRyOQnYnxXmTuB6usZBs2tN49ri2c90Fbilt4YLmbJ6C+jXRYPTRlFkHkNF8w4aC
	 EwLRP3G1WofBGMdg3oCuxPJ+xkvTD7HUj1wUjKGaXC+VO5vki/CIqHT4A5/+7/xxT8eAl
	 +jc6RNg/5Mbc5HH38UOgTOibLQ2EqU8BiakkV6mjTcwuCLntdMb8XdoF6eWXhaoGJKvuE
	 wsUZpGfCeKGLhpVQG8DBH6WbohyaHRuI+Z3jp3fHjrXEKm0UI1dSyKnYaDdrxIU0brA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fOJGg/0Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9C1EF606A320
	for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 11:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOJGg/0Q
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2BFDE1F000D9;
	Thu, 24 Dec 2026 11:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798111827;
	bh=0vJp0lNL6XSr9PlWu74NhAt/5twaKSfWmfLO1eLrkYo=;
	h=From:To:Cc:Subject:Date;
	b=fOJGg/0Q0MOzseZralDsFNPC/tQTlw3plNvXO350Jl5QzpnEh+fFc65/Vq5rrFgsl
	 cUHz+hBWiixyGF0MXdaUjUCBw+dFjVa4NqQy+uG/lPxqG0xlW3CrxuxK3ijIW5hW4G
	 n2N9x02+ocUG5SQaP6pw+bw9K4uD82zR4PlzOkVZlZPR7RH51+2BZr18wq6eM6XuP8
	 bPHd85ZirRK5kChfDuWRYgdToGSTV/a3SvmV5iF4Ya9uRIDqcqNMi0NYzi0gWyQ8Ai
	 z28vcn5ib0IOxDLOhe9MqbGwPEcHOuIX2TxSrko1qvD0JAcfJoQrGW+tORGDu7LYwI
	 bXGgqi2yjwlJA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] atm: duplicate type string when allocating atm_dev
Message-ID: <5ddbf1c8-c76d-4d30-a26d-abef7e2201f7@mail.kernel.org>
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
Date: Thu, 24 Dec 2026 11:30:27 +0000 (UTC)

__alloc_atm_dev() stores the raw type pointer passed to atm_dev_register()
in dev->type instead of owning a copy of the string. Because struct atm_dev
is independently reference-counted and can outlive the caller's backing
object, dev->type can become a dangling pointer. For example,
usbatm_atm_init() calls atm_dev_register() with instance->driver_name
(embedded in struct usbatm_data), which exposes the device on atm_devs
before atm_start() runs. If a concurrent atm_dev_ioctl() for ATM_GETTYPE
obtains a reference via atm_dev_lookup() and atm_start() then fails,
atm_dev_deregister() drops only the initial reference while
usbatm_usb_probe() immediately frees struct usbatm_data, because
usbatm_get_instance() and atm_dev->dev_data were never set (so
usbatm_atm_dev_close() returns early). The ioctl then hits a KASAN
slab-use-after-free in strlen(dev->type). Even after normal initialization,
atm_dev_put() invokes dev->ops->dev_close() before releasing class_dev, so
dev->type can outlive the driver's private data.

Duplicate the type string with kstrdup(type, GFP_KERNEL) in
__alloc_atm_dev(), freeing dev and returning NULL if duplication fails. Add
an internal __free_atm_dev() helper that frees both dev->type and dev, and
use it in atm_release() and in the pre-sysfs error paths of
atm_dev_register() so dev->type is freed on every failure and teardown
path. On atm_register_sysfs() failure, also release atm_dev_mutex after
atm_proc_dev_deregister() and before calling put_device(&dev->class_dev).

By making struct atm_dev unconditionally own a heap copy of dev->type,
readers holding either dev->refcnt or a class_dev reference can safely
access dev->type regardless of whether the caller supplied a heap buffer or
a loadable module string, without changing any external callers or the
dev->type field type.

Fixes: c59bba75fa50 ("[PATCH] USB ATM: new usbatm core")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+3e1326ade397154a22f2@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3e1326ade397154a22f2
Link: https://syzkaller.appspot.com/ai_job?id=446b1980-30c3-4571-852e-8a794e96a623
To: "Chas Williams" <3chas3@gmail.com>
To: "David S. Miller" <davem@davemloft.net>
To: "Eric Dumazet" <edumazet@kernel.org>
To: "Jakub Kicinski" <kuba@kernel.org>
To: <linux-atm-general@lists.sourceforge.net>
To: <netdev@vger.kernel.org>
To: "Paolo Abeni" <pabeni@redhat.com>
To: "Willem de Bruijn" <willemb@google.com>
To: "Duncan Sands" <duncan.sands@math.u-psud.fr>
Cc: "Simon Horman" <horms@kernel.org>

---
diff --git a/net/atm/atm_sysfs.c b/net/atm/atm_sysfs.c
index 0676a9c33..4a4c8489b 100644
--- a/net/atm/atm_sysfs.c
+++ b/net/atm/atm_sysfs.c
@@ -102,7 +102,7 @@ static void atm_release(struct device *cdev)
 {
 	struct atm_dev *adev = to_atm_dev(cdev);
 
-	kfree(adev);
+	__free_atm_dev(adev);
 }
 
 static struct class atm_class = {
diff --git a/net/atm/resources.c b/net/atm/resources.c
index d94dc8221..958868d20 100644
--- a/net/atm/resources.c
+++ b/net/atm/resources.c
@@ -37,13 +37,23 @@ static struct atm_dev *__alloc_atm_dev(const char *type)
 	dev = kzalloc_obj(*dev);
 	if (!dev)
 		return NULL;
-	dev->type = type;
+	dev->type = kstrdup(type, GFP_KERNEL);
+	if (!dev->type) {
+		kfree(dev);
+		return NULL;
+	}
 	dev->signal = ATM_PHY_SIG_UNKNOWN;
 	dev->link_rate = ATM_OC3_PCR;
 
 	return dev;
 }
 
+void __free_atm_dev(struct atm_dev *dev)
+{
+	kfree(dev->type);
+	kfree(dev);
+}
+
 static struct atm_dev *__atm_dev_lookup(int number)
 {
 	struct atm_dev *dev;
@@ -84,9 +94,7 @@ struct atm_dev *atm_dev_register(const char *type, struct device *parent,
 		inuse = __atm_dev_lookup(number);
 		if (inuse) {
 			atm_dev_put(inuse);
-			mutex_unlock(&atm_dev_mutex);
-			kfree(dev);
-			return NULL;
+			goto err_free;
 		}
 		dev->number = number;
 	} else {
@@ -107,27 +115,27 @@ struct atm_dev *atm_dev_register(const char *type, struct device *parent,
 
 	if (atm_proc_dev_register(dev) < 0) {
 		pr_err("atm_proc_dev_register failed for dev %s\n", type);
-		mutex_unlock(&atm_dev_mutex);
-		kfree(dev);
-		return NULL;
+		goto err_free;
 	}
 
 	if (atm_register_sysfs(dev, parent) < 0) {
 		pr_err("atm_register_sysfs failed for dev %s\n", type);
-		atm_proc_dev_deregister(dev);
-		goto out_fail;
+		goto err_dereg_proc;
 	}
 
 	list_add_tail(&dev->dev_list, &atm_devs);
-
-out:
 	mutex_unlock(&atm_dev_mutex);
 	return dev;
 
-out_fail:
+err_dereg_proc:
+	atm_proc_dev_deregister(dev);
+	mutex_unlock(&atm_dev_mutex);
 	put_device(&dev->class_dev);
-	dev = NULL;
-	goto out;
+	return NULL;
+err_free:
+	mutex_unlock(&atm_dev_mutex);
+	__free_atm_dev(dev);
+	return NULL;
 }
 EXPORT_SYMBOL(atm_dev_register);
 
diff --git a/net/atm/resources.h b/net/atm/resources.h
index 4a0839e92..91a992cdc 100644
--- a/net/atm/resources.h
+++ b/net/atm/resources.h
@@ -46,4 +46,5 @@ static inline void atm_proc_dev_deregister(struct atm_dev *dev)
 
 int atm_register_sysfs(struct atm_dev *adev, struct device *parent);
 void atm_unregister_sysfs(struct atm_dev *adev);
+void __free_atm_dev(struct atm_dev *dev);
 #endif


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
